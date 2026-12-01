# Tech Challenge Topic Ladder (Junior -> Senior -> Expert)

Rotate across the 4 domains unless the user specifies one. Pick a topic matching the user's current level that does NOT appear in `CHALLENGE_LOG.md`.

## Level 1: Junior / Fundamentals (Core Mental Models & Everyday Usage)
*Goal: Explain what it is, why we need it, basic how-it-works, and 1-2 practical trade-offs.*

- **Frontend (JS / TS / React / Browser):**
  - `var` vs `let` vs `const`: Scope, Hoisting & Temporal Dead Zone (TDZ)
  - JavaScript `this` Keyword & Arrow Functions vs Regular Functions
  - Value vs Reference in JavaScript (Primitives vs Objects, Shallow vs Deep Copy)
  - Event Bubbling, Capturing & Event Delegation in the DOM
  - React Component Lifecycle, `useState` Batching & `useEffect` Dependency Array
  - Why React Needs `key` in Lists (and Why Array Index Can Break UI)
  - LocalStorage vs SessionStorage vs Cookies (Size, Lifetime, Security Basics)
  - CSS Box Model, Flexbox vs Grid & Positioning (`relative`, `absolute`, `fixed`, `sticky`)
  - TypeScript Basics: `interface` vs `type`, `any` vs `unknown` vs `never`
- **Backend / Networking / DB:**
  - HTTP Request/Response Cycle, Status Codes (2xx, 3xx, 4xx, 5xx) & Idempotency (`GET/PUT/DELETE` vs `POST`)
  - DNS Resolution: What Happens When You Type a URL in the Browser?
  - Authentication Basics: Session-Cookie vs JWT (Pros & Cons)
  - Database Indexing Basics (What is an Index, Why Reads Get Faster & Writes Get Slower)
  - SQL `JOIN` Types (`INNER`, `LEFT`, `RIGHT`) & N+1 Query Problem
- **CS Fundamentals:**
  - Stack vs Heap Memory (Where Variables and Objects Live)
  - Process vs Thread (Basics & Everyday Examples)
  - Array vs Linked List vs Hash Map (Time Complexity & When to Use Which)
- **DevOps / Cloud / Security:**
  - Git Fundamentals: `merge` vs `rebase`, `fetch` vs `pull`
  - Docker Basics: Image vs Container & How Dockerfile Layers Work
  - Web Security Basics: XSS vs CSRF (How They Attack & Basic Defenses)

## Level 2: Mid-Level / Intermediate (Internals, Protocols & Common Pitfalls)
*Goal: Understand internal mechanics, protocol flows, and common production bugs.*

- **Frontend (JS / TS / React / Browser):**
  - JavaScript Event Loop: Call Stack, Web APIs, Macrotasks vs Microtasks
  - Closures & Practical Use Cases (Data Privacy, Memoization, Stale Closure Bug in React)
  - Browser Critical Rendering Path (HTML -> DOM, CSS -> CSSOM, Render Tree, Reflow vs Repaint)
  - React Re-rendering Triggers & Optimization (`React.memo`, `useMemo`, `useCallback` — When They Actually Help)
  - Browser Caching (`Cache-Control`, `ETag`, `304 Not Modified`) vs Client Cache (React Query / SWR)
  - CORS & Preflight Requests (`OPTIONS`) Under the Hood
  - Async JavaScript: Promises, `async/await` & `Promise.all` vs `Promise.allSettled`
- **Backend / Networking / DB:**
  - TCP 3-Way Handshake vs UDP & HTTP/1.1 Keep-Alive vs HTTP/2 Multiplexing
  - Database Connection Pooling & Why Too Many Connections Crash DBs
  - ACID Transactions & Basic Isolation Levels (Dirty Read, Non-Repeatable Read)
  - Rate Limiting Algorithms (Token Bucket, Fixed Window vs Sliding Window)
  - REST vs GraphQL vs gRPC (Trade-offs & When to Pick Each)
- **CS Fundamentals:**
  - Prototypal Inheritance & `[[Prototype]]` Chain in JavaScript
  - Concurrency vs Parallelism & Deadlock Basics
  - B-Tree Structure: Why Databases Use B-Trees Instead of Binary Search Trees
- **DevOps / Cloud / Security:**
  - Reverse Proxy vs Forward Proxy vs Load Balancer (Nginx Basics)
  - HTTPS & TLS Handshake (Asymmetric vs Symmetric Encryption)
  - OAuth 2.0 Authorization Code Flow (with PKCE for SPAs)

## Level 3: Advanced (Performance, Concurrency & Production Deep Dives)
*Goal: Analyze bottlenecks, memory/CPU behavior, and distributed edge cases.*

- **Frontend (JS / TS / React / Browser):**
  - React Fiber Architecture, Concurrent Rendering & Transitions (`useTransition`)
  - SSR vs SSG vs ISR vs Streaming SSR & Hydration Mismatches
  - Web Performance & Core Web Vitals (LCP, INP, CLS — Root Causes & Fixes)
  - V8 Garbage Collection (Generational GC, Mark-and-Sweep) & Common Memory Leaks in SPAs
  - Web Workers, Service Workers & Offline-First Strategies
  - Bundle Optimization: Code Splitting, Tree Shaking & Dynamic Imports Under the Hood
- **Backend / Networking / DB:**
  - PostgreSQL MVCC (Multi-Version Concurrency Control) & Vacuuming
  - Distributed Caching Pitfalls: Cache Stampede, Penetration & Avalanche
  - Message Queues (Kafka/RabbitMQ): At-Least-Once Delivery & Idempotent Consumers
  - Write-Ahead Logging (WAL) & Database Crash Recovery
- **CS Fundamentals:**
  - Virtual Memory, Paging & Page Faults
  - B-Tree vs B+Tree vs LSM-Tree (Read-Heavy vs Write-Heavy Engines)
  - Non-blocking I/O Multiplexing (`epoll` / `kqueue` & Node.js libuv)
- **DevOps / Cloud / Security:**
  - CI/CD Deployment Strategies: Rolling, Blue-Green & Canary
  - Linux Namespaces & Cgroups (How Containers Isolate Processes)
  - SSRF & Insecure Deserialization Vulnerabilities

## Level 4: Expert / System Design (Architecture & Trade-offs at Scale)
*Goal: Design fault-tolerant, scalable systems and reason about multi-variable trade-offs.*

- **Frontend Architecture at Scale:**
  - Micro-Frontends Architecture, Module Federation & Shared Dependency Pitfalls
  - Real-time Collaborative Apps: Operational Transformation (OT) vs CRDTs
  - Designing a High-Throughput Frontend Feed / Virtualized Infinite Scroll Engine
- **Backend / Distributed Systems:**
  - Consistent Hashing & Virtual Nodes (Dynamo / Redis Cluster)
  - CAP Theorem, PACELC & Consensus Algorithms (Raft Leader Election)
  - Distributed Transactions: Saga Pattern vs Two-Phase Commit (2PC)
  - Database Sharding Strategies, Hot Partitions & Replication Lag
- **CS / High-Throughput Systems:**
  - CPU Cache Lines, False Sharing & Lock-Free CAS
  - Zero-Copy Networking (`sendfile`, `mmap`) & Backpressure Propagation
- **DevOps / Cloud Infrastructure:**
  - Kubernetes Control Loop, Scheduler & `etcd`
  - Multi-Region Active-Active Architecture & Failover Strategies
