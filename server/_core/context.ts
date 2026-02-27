import type { CreateExpressContextOptions } from "@trpc/server/adapters/express";
import type { User } from "../../drizzle/schema";
import { sdk } from "./sdk";

export type TrpcContext = {
  req: CreateExpressContextOptions["req"];
  res: CreateExpressContextOptions["res"];
  user: User | null;
};

export async function createContext(
  opts: CreateExpressContextOptions
): Promise<TrpcContext> {
  let user: User | null = null;

  if (process.env.NODE_ENV === "development") {
    // In development, inject a fake super_admin user so the app can run without OAuth.
    user = {
      id: 1,
      openId: "dev-open-id",
      name: "Dev Super Admin",
      email: "dev@example.com",
      loginMethod: "dev",
      role: "super_admin",
      createdAt: new Date(),
      updatedAt: new Date(),
      lastSignedIn: new Date(),
      // For multi-tenant routers that expect a clientId (e.g. calendars, brand),
      // we tie this dev user to client 1.
      clientId: 1,
    } as any;
  } else {
    try {
      user = await sdk.authenticateRequest(opts.req);
    } catch (error) {
      // Authentication is optional for public procedures.
      user = null;
    }
  }

  return {
    req: opts.req,
    res: opts.res,
    user,
  };
}
