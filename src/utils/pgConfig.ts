import 'dotenv/config'
import pgPromise from 'pg-promise'
import env from '../utils/EnvValidation'

const pgp = pgPromise();

export const db = pgp({connectionString:process.env.POSTGRES_PRISMA_URL});


