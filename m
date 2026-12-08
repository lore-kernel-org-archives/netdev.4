Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702003;
	b=1S8DpUVkk3hmxzj6FeLFXHfEQ3vP163VanCYAixHRYS4angzXEqU4n16YgGvbtqnhzKd
	 Hoa2qDVgnRv/NDCmM3SIA6nZGGwsYzC0UQq9xZmeV0uB70d4/TS4PnRZcDWkeAzA5UMdO
	 qj0/EfJGN+kLDrZaiAG/oPHzFEKXT19lwEATnP6LUYaVJJD7LLHEeTa0dOMtJdLXBnTdr
	 8MYdpPsUt6IQT6kgKO/FRi1EMk/XgDbOQ8+4oSsf0J2/UtU4tP3OqYigAGAnYMyNTu7aW
	 j4wrh2CpSwUldGhgSOPCtfB9IxQRYLB0i3u1KDcVRO6kJEau0QRz5/C83bnQxLugMxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702003;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=PR9ANiz22xtXEaBXX4BRQ3wZDMWTiV0c4emhEhVlTaI=;
	b=mMgAc5dv1XBI3LTZ893ZlOFBPIHsAIrygxdurf+1vm+mgfLpIeEOyYuLQJunLujBX6Ne
	 hdIP6F2NUGdhD6ePnpGFctLQwxCx9pm3oDoxN/deexH92xS/k5XU6RUHI3NTMH5w39U9Y
	 amv3vqi0hmm66H9hQzz3B/8vJ54GRcWNYRqDd/rg+NMI+VVHo8KUIOfuq99gP4oap+Anr
	 kvydFoOgzXLO29vPEjY09Ge+82aaBN4VFvU3gop9iydta8iKMhx3IRV+aVuw4qFpyrye/
	 7cBRBdid0xEKfn2T1Nf2mYsrbfxiozQCc1HqE0dk54MJJ72jJlTjaPnuNjWgYfE2ztw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b="GC/4JZXq";
	arc=none smtp.remote-ip=109.224.244.117
Received: from mail-244117.protonmail.ch (mail-244117.protonmail.ch [109.224.244.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9B4606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 03:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D9B4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=GC/4JZXq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796702000; x=1796961200;
	bh=PR9ANiz22xtXEaBXX4BRQ3wZDMWTiV0c4emhEhVlTaI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=GC/4JZXq+riEwkbEPSw9xDQ+MTQ1+0pGvnfKdUiNzTeVu8weFB/j4aL99jWk17lE4
	 GKZF+hzJ+5mnAdVKVyB5AXfniV/JdNQfFvA1F2H4hh87gvWKvGxLVPaX55B+7rqx4t
	 taQQglCfl+yCu2XETbHX9GW8dawvs6KRiWKdKz+QRdIT1R73SX9ShRlWkWnNIvESfB
	 WQHMrHZyp7DMI98avz9lytuPDhUBmGCMSwraYZKB0lyf+ihnotDkvJdOuYZWHaVy24
	 EXM1JDfhMsGSKQLpRtg2uaY4zHvb33qzke1xLOzLnQCOh8/yZZcZ7TiPTAxSQmzv3W
	 RFiF+P5pdHf2g==
Date: Tue, 08 Dec 2026 03:53:15 +0000
To: bpf@vger.kernel.org
From: Paul Moses <p@1g4.org>
Cc: netdev@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, edumazet@kernel.org, ncardwell@google.com, Paul Moses <p@1g4.org>
Subject: [PATCH bpf 3/3] bpf: Validate TCP option lengths in bpf_tcp_ops_store_hdr_opt()
Message-ID: <20261208035253.665405-4-p@1g4.org>
In-Reply-To: <20261208035253.665405-1-p@1g4.org>
References: <20261208035253.665405-1-p@1g4.org>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: 33787fbe2f08c99c16c3d0fd1233f3c653478d9a
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

bpf_tcp_ops_store_hdr_opt() looks for the first NOP in the reservation.
If an option length exceeds the bytes left, op advances past opend.
The writer then stores opend - op in the unsigned remaining_opt_len.
If the length byte is missing, the walk stops at the kind byte and
the writer treats it as free space.

Check the starting offset against the header length and each option
length against the bytes left. Return -EFAULT for a malformed option
and -ENOSPC if EOL ends the list. The first NOP still marks the start
of free space.

Fixes: 3bb54768fe3e ("bpf: tcp: Support parse/len/write header option hooks=
 in bpf_tcp_ops")
Signed-off-by: Paul Moses <p@1g4.org>
---
 net/ipv4/bpf_tcp_ops.c | 51 ++++++++++++++++++++++++++----------------
 1 file changed, 32 insertions(+), 19 deletions(-)

diff --git a/net/ipv4/bpf_tcp_ops.c b/net/ipv4/bpf_tcp_ops.c
index 432ca0783771..c6e0449666dc 100644
--- a/net/ipv4/bpf_tcp_ops.c
+++ b/net/ipv4/bpf_tcp_ops.c
@@ -102,32 +102,45 @@ static struct bpf_tcp_ops __bpf_tcp_ops =3D {
 =09.dequeue_rcvq =3D dequeue_rcvq_stub,
 };
=20
+static int bpf_tcp_ops_append_off(const u8 *hdr, u32 off, u32 end)
+{
+=09if (off > end)
+=09=09return -EFAULT;
+
+=09while (off < end && hdr[off] !=3D TCPOPT_NOP) {
+=09=09u8 olen;
+
+=09=09if (hdr[off] =3D=3D TCPOPT_EOL)
+=09=09=09return -ENOSPC;
+=09=09if (end - off < 2)
+=09=09=09return -EFAULT;
+=09=09olen =3D hdr[off + 1];
+=09=09if (olen < 2 || olen > end - off)
+=09=09=09return -EFAULT;
+=09=09off +=3D olen;
+=09}
+
+=09return off;
+}
+
 BPF_CALL_4(bpf_tcp_ops_store_hdr_opt, void *, ctx, const void *, from,
 =09   u32, len, u64, flags)
 {
-=09u64 *args =3D ctx;
-=09struct sk_buff *skb =3D (void *)(unsigned long)args[1];
 =09struct bpf_sock_ops_kern sock_ops =3D {};
-=09u32 opt_off =3D args[5];
-=09u8 *op, *opend;
+=09struct sk_buff *skb;
+=09u64 *args =3D ctx;
+=09u32 hdr_len;
+=09int off;
=20
-=09/*
-=09 * bpf_tcp_ops does not keep track of the end of the written TCP header
-=09 * options, so search for it every time the helper is called. The free
-=09 * space is NOP-filled, so a TCPOPT_NOP ends the search rather than bei=
ng
-=09 * skipped as in a normal option walk in sockops.
-=09 */
-=09op =3D skb->data + opt_off;
-=09opend =3D skb->data + tcp_hdrlen(skb);
-=09while (op < opend && *op !=3D TCPOPT_NOP) {
-=09=09if (*op =3D=3D TCPOPT_EOL || op + 1 >=3D opend || op[1] < 2)
-=09=09=09break;
-=09=09op +=3D op[1];
-=09}
+=09skb =3D (void *)(unsigned long)args[1];
+=09hdr_len =3D tcp_hdrlen(skb);
+=09off =3D bpf_tcp_ops_append_off(skb->data, args[5], hdr_len);
+=09if (off < 0)
+=09=09return off;
=20
 =09sock_ops.skb =3D skb;
-=09sock_ops.skb_data_end =3D op;
-=09sock_ops.remaining_opt_len =3D opend - op;
+=09sock_ops.skb_data_end =3D skb->data + off;
+=09sock_ops.remaining_opt_len =3D hdr_len - off;
=20
 =09return __bpf_sock_ops_store_hdr_opt(&sock_ops, from, len, flags);
 }
--=20
2.56.0.lol.gf7de81456940

