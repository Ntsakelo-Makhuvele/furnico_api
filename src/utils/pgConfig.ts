import 'dotenv/config'
import pgPromise from 'pg-promise'
import env from '../utils/EnvValidation'

const pgp = pgPromise();

export const db = pgp({connectionString:env.DB_CONNECTION_STRING});