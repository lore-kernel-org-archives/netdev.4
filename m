Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134533;
	b=C7O7B6ysfuPDx95n4EN/4Fmh5Pmn3Njqy42vO/ix3KcCHnrT64GFV8E85lqMgbCpMBZS
	 UPtyMyHfntNGeXCXzpe/MpG21e4GatS8QtCV1ML/oCPuRZiBkCNTfx+A9xlwCGzMSOtef
	 BFlWECr9aXmqkUVfbqrkQvr2QeVt8T9Q5p8ORfgKmhuJQkDPmeCL42AoRexqZfoGvA1Yi
	 uzGjhdBjCkpl/2qxyzQG2nop0wT24eOwtdWC4gir1x+pDsnQK7Dg7ZJqWwgvFnXyZHXOZ
	 di9IhcOZHp0p40caivy0fumX8lN10KBoUS4k3F8Rg8XAdEpDbUKzv9CtGTbC86UmCuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134533;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=R2m/l0wB/x3r/0qytKAvpR2uJId+jOQ0gzg/T62XDGE=;
	b=ziYmiREavZstYRRP0t/oQxQ9jQ9Sbrh2oyU2QfKuHzuebUAOVCRMeBCkXKBJDkuVOTvd
	 tENIP8XqiIGtekKe99Ay3u5T1fGzAEM0wMWlnYUxremby412+cMesblY7qkQvgbx6fftT
	 bnO5BtCjNG5t7n7I9vD61k0JDJ57s64pM2Ilzi4JTujm7UA4WcLtT2SRTtbFxEdrErq6D
	 6nARL2bM3S7/sGAGjDZKbyrnE8QnoV9kFxglXkJX0VOw26y5l6Ppkv6nOKBaVUfz8aorh
	 jGGGsgu7dYJHyouxNkmO3uJcQFzypzVXHS9Dzm72hyulRM55ePnWeSyxd+RU4ERMk2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n36XXsJe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E27A606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 14:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n36XXsJe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9B431F000C1;
	Tue,  1 Dec 2026 14:15:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134532;
	bh=R2m/l0wB/x3r/0qytKAvpR2uJId+jOQ0gzg/T62XDGE=;
	h=From:Date:Subject:To:Cc;
	b=n36XXsJe3zlWZa5kLxzU2lzP8bUoPWdgUGQcd3IllfKGUZ2aA2kSXD/wTBdZfnRKG
	 qR6RZzTqfSVINyFNH0VPx6249Ds4MuX0envempveVoEHgy2PF4arPVvMohtyoVOeOE
	 jSPZIsLbjWEMDPbvvH/ikvRU4lEQFZZ6O8EGBXWW+MnUOaKdqpjkAjLAYL9z0EPbSt
	 9EIHjAQt7IyTcFnkHIKzQgP5sd9PM9KBxnhJleApYzADeUVxvUGtL2/EUiFikUZQx0
	 4T7QPGeOguAmtNMIF650LHwAZUjZxfAzMm66SinMDX92VJuf3oYFxj+Y97rh4raRkx
	 r8wU93AVSpDtQ==
From: Simon Horman <horms@kernel.org>
Date: Tue, 01 Dec 2026 14:14:48 +0000
Subject: [PATCH net-next v3] tools: ynl-gen: avoid shadow local variable
 declarations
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-ynl-scope-v3-1-7a5588f05e8b@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQqDMBREryJ/3RR/kobaVe9RujDxq6GSSCJBE
 e/ekJWFLoeZ92aHSMFShEe1Q6Bko/UuB3GpwIytG4jZLmfgNVeI2LDNTSwaPxNTElvBJRe17CH
 v50C9XYvrBY4W5mhd4J2b0cbFh62cJCz9H19ChqwTujaNkp00+vmh4Gi6+jAUTeInlIszyjPa3
 /TdKK0FGvxBj+P4ApTBenroAAAA
X-Change-ID: 20261119-ynl-scope-641a3242304f
To: Donald Hunter <donald.hunter@gmail.com>, 
 Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: =?utf-8?q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>, 
 Chuck Lever <cel@kernel.org>, Willem de Bruijn <willemb@google.com>, 
 netdev@vger.kernel.org, Simon Horman <horms@kernel.org>
X-Mailer: b4 0.14.3

Commit 099902fc66f8 ("tools: ynl-gen: avoid repetitive variables
definitions") moved away from block-scoped to function-scoped local
variables. However, it appears to have missed updating _multi_parse().
And with the following patch set applied, a shadow declaration of len
occurred for a string attribute.

- [PATCH net-next v3 00/10] Deliver TLS session tags to upper-layer consumers (NFSD)
  https://lore.kernel.org/all/20261113-tls-session-tags-v3-0-91271964cdb0@kernel.org/

Address this by using the same set-based mechanism used in the cited
commit to marshal local variables to be declared at the function-level.

The size_t variant of len is renamed as size to avoid the case where a
variable of the same name has two different types in the same scope.
This has not been observed in the wild AFAIK.

During review the topic of consistent code generation was raised.
Accordingly, unlike earlier revisions of this patch, minimal use of
var_set is made, leaving other variable handling as-is. And, for good
measure, var_set is sorted when appended to local_vars.

I am not marking this as a fix, as I do not believe the problem
described here manifests in-tree at this time.

Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261123-ynl-scope-v2-1-f5b8c6bb31c1@kernel.org
Acked-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Simon Horman <horms@kernel.org>
---
Changes in v3:
- Preserve deterministic code creation (Sashiko)
- Also remove now unnecessary ri.cw.nl() from 'string' case (Sashiko)
- See: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261123-ynl-scope-v2-1-f5b8c6bb31c1@kernel.org
- Link to v2: https://lore.kernel.org/r/20261123-ynl-scope-v2-1-f5b8c6bb31c1@kernel.org

Changes in v2:
- Use var.add(string) rather than var | set([string]) to add string
  elements to set.
  See: https://docs.astral.sh/ruff/rules/unnecessary-literal-set/
- Edited commit message
- Dropped Fixes tag
- Included Ack from Jakub
- Link to v1: https://lore.kernel.org/r/20261119-ynl-scope-v1-1-d3b0c964d4cb@kernel.org
---
 tools/net/ynl/pyynl/ynl_gen_c.py | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/tools/net/ynl/pyynl/ynl_gen_c.py b/tools/net/ynl/pyynl/ynl_gen_c.py
index 4aca51396a9e..a609dfd24421 100755
--- a/tools/net/ynl/pyynl/ynl_gen_c.py
+++ b/tools/net/ynl/pyynl/ynl_gen_c.py
@@ -2208,7 +2208,7 @@ def _multi_parse(ri, struct, init_lines, local_vars):
             var_set |= set(l_vars) if l_vars else set()
         except Exception:
             pass  # _attr_get() not implemented by simple types, ignore
-    local_vars += list(var_set)
+
     if indexed_arrays or multi_attrs:
         local_vars.append('int i;')
     if needs_parg:
@@ -2219,6 +2219,13 @@ def _multi_parse(ri, struct, init_lines, local_vars):
 
     for arg in sorted(all_multi):
         local_vars.append(f"unsigned int n_{struct[arg].c_name} = 0;")
+        aspec = struct[arg]
+        if aspec.type == 'binary' and 'struct' in aspec:
+            var_set.add('size_t size;')
+        elif aspec.type == 'string':
+            var_set.add('unsigned int len;')
+
+    local_vars += sorted(var_set)
 
     ri.cw.block_start()
     ri.cw.write_func_lvar(local_vars)
@@ -2304,14 +2311,12 @@ def _multi_parse(ri, struct, init_lines, local_vars):
         elif aspec.type in scalars:
             ri.cw.p(f"dst->{aspec.c_name}[i] = ynl_attr_get_{aspec.type}(attr);")
         elif aspec.type == 'binary' and 'struct' in aspec:
-            ri.cw.p('size_t len = ynl_attr_data_len(attr);')
+            ri.cw.p('size = ynl_attr_data_len(attr);')
             ri.cw.nl()
-            ri.cw.p(f'if (len > sizeof(dst->{aspec.c_name}[0]))')
-            ri.cw.p(f'len = sizeof(dst->{aspec.c_name}[0]);')
-            ri.cw.p(f"memcpy(&dst->{aspec.c_name}[i], ynl_attr_data(attr), len);")
+            ri.cw.p(f'if (size > sizeof(dst->{aspec.c_name}[0]))')
+            ri.cw.p(f'size = sizeof(dst->{aspec.c_name}[0]);')
+            ri.cw.p(f"memcpy(&dst->{aspec.c_name}[i], ynl_attr_data(attr), size);")
         elif aspec.type == 'string':
-            ri.cw.p('unsigned int len;')
-            ri.cw.nl()
             ri.cw.p('len = strnlen(ynl_attr_get_str(attr), ynl_attr_data_len(attr));')
             ri.cw.p(f'dst->{aspec.c_name}[i] = malloc(sizeof(struct ynl_string) + len + 1);')
             ri.cw.p(f"if (!dst->{aspec.c_name}[i])")



