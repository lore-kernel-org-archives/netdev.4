Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153510;
	b=x+5/kxj+fw+wMb6SmY/zT0R+Zga8gE8G2pWkqf19YkDfHFeAuJBQqrNwOzSi6lEvIeMU
	 GtXMmwGrb4PZAYt0G3VtSdSPV0FZ0tFnmscoZRDlL9wxFA4SmWi2LsHUMStxMHh/gWViN
	 44TUq6yyH3zADFdpZGOYav0RYvajGkkBR5osaK4i1d8X2vch2HJz/YiQ5hnytuciP4b0z
	 rKluyKdNsyI9aGyTzyxApnqvoPNJj6/7mXQPhf+9oFPMsqag7gJj8XE8yVotq87va5/ye
	 YzG92TJHt7rWRAaT9iw/p0EWTWUWrXDEbYehV23OAPUn7KKZ5DGuPBDV+PuVOcRzdYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153510;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/K7jQwN2DjsDfsnek6lfqm2UM1GeekeqSGZlUvxpx/A=;
	b=jrhowiuMc+57PDigcKLUT4LvfvcQIrDVuKK2SmNF/v0BEpEeUEKfazGFakCHF6P1euKT
	 8eUxUyWzM9qyZ5KN9797BI8iYG6/OYDjuUD8lREC52fgn+Bj56lLWOXkCuhIv7pQz8TDd
	 ggwmLpiLh0Ymol2UUovohes1GWOSJYYZI2qV/JbY/79VK7j/FnXqrTuPgyGKzSe9g7Oh9
	 REOsLpBCelal/SudeTjilqGI9zdHymhfXK3ukivePXfnq2qtxcPHkkghtRTSkqQUfqTtf
	 heT9JNujW9AQjAZXlurixSf1IdfN+sEdpJIGwZzPOaMJ9k3wLsK5qIZ4Q5b1yz4HhPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzhYyonW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAAC3606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 19:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzhYyonW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153510;
	b=2+q5MdlXRG+9JsTNBB42ahAeycb36v8xU1DkXK32EHSTQka3Wq2ygVWITXJZtK++D8x6
	 50+uzK++M7N/iHXFKBctDJbACYJkBLp52rVr1ztWccJfLVMJu4lpeuWQd4Oom12sao9Qg
	 a/5PLgdPyCDk2zNQMXVLtgKWm0OCoSla3mtuK7rQOK72T8C72ZDfeSiBXHXfuMn+GbrBz
	 RWJGtkbJHDDQiXe0GlFTPfz/wivtzmS5smnPIcIP4ZpY7Tc+ouItI6O7r48iejZc69FQ4
	 LDAIbbYtJ8K63DHN6XMAMoI95DpYoN0On13Ana2K4rFqBbvPUXyOt7U8Eovyznb6KiQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153510;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/K7jQwN2DjsDfsnek6lfqm2UM1GeekeqSGZlUvxpx/A=;
	b=kO3OfjiN0WrmJTsRksoBYzjvKSnmJU3TIftzIlrwatpFqmGE8X5LTQi9Apn+Kexibe1P
	 I9TZi6mtTQlo8RD6hsFhJ0+a4DGIX/haO6S7vOpRFnDnujrC3boEX5llVjcK3JZP5GWRs
	 pwzMD2gpy6XN37nZ2Jb1FlQlvxRQMjhYzpAiWpYQ2VkqI0AAKZpwvRHBcofb1+jUUBnIP
	 5cMP+SA5JSxuATag8BZLF3068p85p7wW0MmbNLqO2qYCDOh4QJVCkGQ9mjgZHM51/lOYE
	 xE4PYG2m8LF0CUC98JaBpufJKt5RT7HmRxGwbEiNQw7Dd/1WNhsfxi0DdghAZBKzxVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B6AD1F00893;
	Tue,  1 Dec 2026 19:31:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153510;
	bh=/K7jQwN2DjsDfsnek6lfqm2UM1GeekeqSGZlUvxpx/A=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lzhYyonWFxOCKj27D+eY2dry0lE3kdHQDoO5VLsdmfHNXnJOi4jF9gav3w7fNpWUF
	 7BFAQfU6pNNOtUTpq+Yo3rYticNbk5uHMUNjOkC+mgY61CuKIBI2ScNRBa2oU+A1S1
	 SpodZGqdU8HGRTiCNj+mZSXwppWpI7jz4mx2Fup3nUD42siYsCmX0r9J1vDht0KhlZ
	 PUsu0zR1ZbgSji4F+vzf+RweaQZ/uCciZnGoN1oChxweWfepJA+buhWHCWywXkLTzj
	 9+tPNCx0ky54jyl4YhO/W2ifEy4Prk3karHm7z+Jd9HZL5JLHiLtfb9MsfEnWzJwd0
	 JorsuFY1mV4pg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 00D294EFBE;
	Tue,  1 Dec 2026 19:31:48 +0000 (UTC)
From: Amir Hosseini via B4 Relay <devnull+me.amir.fyi@kernel.org>
Date: Tue, 01 Dec 2026 19:31:32 +0000
Subject: [PATCH net] tcp: avoid table_perturb overflow on single node hosts
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-tcp-perturb-kvmalloc-v1-1-deee7c745fa3@amir.fyi>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQ6CMBAFf4Xs2SZ0URP8FeOBloeuYmm2hZgQ/
 p2qx5lkZqUEFSS6VCspFkkyhQL2UJF/dOEOI31h4prPlmtrso8mQvOszryWdzeOkzeMpsfp6Nq
 WHZU0Kgb5/LZXCsh0+8s0uyd8/g5p23aPjf2VfQAAAA==
X-Change-ID: 20261201-tcp-perturb-kvmalloc-2e3de54b992b
To: Eric Dumazet <edumazet@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Muchun Song <muchun.song@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>, netdev@vger.kernel.org, 
 linux-mm@kvack.org, Amir Hosseini <me@amir.fyi>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153508; l=3223;
 i=me@amir.fyi; s=archbox; h=from:subject:message-id;
 bh=Ai3HPZihEw+5Hz9flZcmgpEEsuAzaMDkx4DOoIO1QLg=;
 b=s3dhcGGtlkpw6JjlHaQas76jqCioUncm9Pi9ucGyfkkq9zBFvf7ZVYsGtKna1fpVZnZeMxyLA
 kQHzQf/1Ph3B/J65ekbusCaZjnbnRJxfbp2BCXSfIdrTGMA/rSwSVe5
X-Developer-Key: i=me@amir.fyi; a=ed25519;
 pk=YmuzvXl0k+J8pTqIG0kjwtCeJ1ggyIgBHm2jFmzNbeU=
X-Endpoint-Received: by B4 Relay for me@amir.fyi/archbox with auth_id=1620
X-Original-From: Amir Hosseini <me@amir.fyi>
Reply-To: me@amir.fyi
Content-Transfer-Encoding: 7bit

From: Amir Hosseini <me@amir.fyi>

Since commit e67b72b90b7e ("tcp: use alloc_large_system_hash() to
allocate table_perturb"), table_perturb is allocated with
alloc_large_system_hash(). On NUMA hosts it uses vmalloc(), but on
single node hosts it needs one contiguous 256KB block.

When there is no such block, for example after many HugeTLB pages were
reserved at boot, the table is made smaller without telling the caller.
__inet_hash_connect() still uses all INET_TABLE_PERTURB_SIZE entries,
so the first connect() writes past the end of the table.

I hit this on a single node QEMU guest with KASAN and
fail_page_alloc=1,100,1578,1. The table got half its size and the
kernel crashed in __inet_lookup_established().

Allocate the table the same way inet_ehash_locks_alloc() does. Use
vmalloc() on NUMA hosts as before, and kvmalloc() on other hosts. If
there is no contiguous block, kvmalloc() falls back to vmalloc().

The reproducer and testing were done with the help of Claude Code.

Fixes: e67b72b90b7e ("tcp: use alloc_large_system_hash() to allocate table_perturb")
Cc: stable@vger.kernel.org
Suggested-by: Mike Rapoport <rppt@kernel.org>
Link: https://lore.kernel.org/all/aw7fxwCeHX5jFYW1@kernel.org/
Signed-off-by: Amir Hosseini <me@amir.fyi>
---
Mike suggested kvmalloc_array() in the mm thread [1]. In 2022 Eric
preferred to spread this table over NUMA nodes [2], so this patch keeps
vmalloc() on NUMA hosts.

Since commit a06157804399 ("mm/vmalloc: request large order pages from
buddy allocator"), vmalloc() takes this table as one large page. So in
my 2 node test it stays on one node anyway, like the other boot time
hash tables.

[1] https://lore.kernel.org/all/20261123-mm-hash-low-limit-v1-1-8a803aa8ac70@amir.fyi/
[2] https://lore.kernel.org/all/CANn89iKeOfDNmy0zPWHctuUQMb4UTiGxza9j3QVMsjuXFmeuhQ@mail.gmail.com/
---
 net/ipv4/inet_hashtables.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/net/ipv4/inet_hashtables.c b/net/ipv4/inet_hashtables.c
index 860145d810ed..e6a531e1b2cf 100644
--- a/net/ipv4/inet_hashtables.c
+++ b/net/ipv4/inet_hashtables.c
@@ -1310,12 +1310,19 @@ void __init inet_hashinfo2_init(struct inet_hashinfo *h, const char *name,
 	}
 
 	/* this one is used for source ports of outgoing connections */
-	table_perturb = alloc_large_system_hash("Table-perturb",
-						sizeof(*table_perturb),
-						INET_TABLE_PERTURB_SIZE,
-						0, 0, NULL, NULL,
-						INET_TABLE_PERTURB_SIZE,
-						INET_TABLE_PERTURB_SIZE);
+	if (num_online_nodes() > 1) {
+		/* Use vmalloc() to allow NUMA policy to spread pages
+		 * on all available nodes if desired.
+		 */
+		table_perturb = vmalloc_array(INET_TABLE_PERTURB_SIZE,
+					      sizeof(*table_perturb));
+	}
+	if (!table_perturb)
+		table_perturb = kvmalloc_array(INET_TABLE_PERTURB_SIZE,
+					       sizeof(*table_perturb),
+					       GFP_KERNEL);
+	if (!table_perturb)
+		panic("TCP: failed to alloc table_perturb");
 }
 
 int inet_ehash_locks_alloc(struct inet_hashinfo *hashinfo)

---
base-commit: c712df600d056cc35ef7621e43c8e12513bae886
change-id: 20261201-tcp-perturb-kvmalloc-2e3de54b992b

Best regards,
--  
Amir Hosseini <me@amir.fyi>


