

\## Entity Relationship Diagram



```mermaid

erDiagram

&#x20;   USERS ||--o{ DOCUMENTS : creates

&#x20;   CATEGORIES ||--o{ DOCUMENTS : contains

&#x20;   DOCUMENTS ||--o{ DOCUMENT\_TAGS : has

&#x20;   TAGS ||--o{ DOCUMENT\_TAGS : assigned\_to



&#x20;   USERS {

&#x20;       BIGINT id PK

&#x20;       VARCHAR username UK

&#x20;       VARCHAR email UK

&#x20;       VARCHAR password\_hash

&#x20;       TIMESTAMPTZ created\_at

&#x20;   }



&#x20;   DOCUMENTS {

&#x20;       BIGINT id PK

&#x20;       VARCHAR title

&#x20;       TEXT content

&#x20;       VARCHAR status

&#x20;       BIGINT user\_id FK

&#x20;       BIGINT category\_id FK

&#x20;       TIMESTAMPTZ created\_at

&#x20;       TIMESTAMPTZ updated\_at

&#x20;   }



&#x20;   CATEGORIES {

&#x20;       BIGINT id PK

&#x20;       VARCHAR name UK

&#x20;       TEXT description

&#x20;       TIMESTAMPTZ created\_at

&#x20;   }



&#x20;   TAGS {

&#x20;       BIGINT id PK

&#x20;       VARCHAR name UK

&#x20;       TIMESTAMPTZ created\_at

&#x20;   }



&#x20;   DOCUMENT\_TAGS {

&#x20;       BIGINT document\_id PK, FK

&#x20;       BIGINT tag\_id PK, FK

&#x20;   }

```



