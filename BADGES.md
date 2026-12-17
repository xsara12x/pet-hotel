# Pet Hotel — Staff Badges

| staff member | job | badge | door (scope) | why this is the smallest that works |
| :--- | :--- | :--- | :--- | :--- |
| Mary (`mary@saranasser821gmail.onmicrosoft.com`) | Food inspector | `Reader` | Storage account (`lab13sara`) | Lets Mary find and open the storage account without seeing the rest of the floor or changing settings. |
| Mary (`mary@saranasser821gmail.onmicrosoft.com`) | Food inspector | `Storage Blob Data Reader` | Container (`fridge`) | Lets Mary read and list food files inside `fridge` only, and blocks adding or deleting files. |
| Bella (`bella@saranasser821gmail.onmicrosoft.com`) | Manager | `Contributor` | Resource group (`rg-floor-sara`) | Lets Bella create and manage resources in the floor, but stops her from giving badges to others. |
| Emily (`emily@saranasser821gmail.onmicrosoft.com`) | Visitor | `Reader` | Resource group (`rg-floor-sara`) | Lets Emily view everything in the floor without changing resources or reading files in `fridge`. |
| Nora | Night guard | `Reader` | The floor | Needs to check the storage room at night |