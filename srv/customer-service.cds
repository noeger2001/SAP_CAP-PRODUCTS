using { com.miProject as miProject } from '../db/schema';

service CustomerService {
    entity CustomerSrv as projection on miProject.Customer;
}