Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884101;
	b=mmu3bGAROhTbtkQq4SSbOhNBcoAUSBQ+XqVk3pSoIuxWNvmclVJun5+APmEPJ2x8jUcS
	 Z4Yn/GA8jQR1EhYO+5Fcf/sqh2LyLg0DUkTYSsy5/c/W0AEp469MqEFCmHa0xa9d3KsqO
	 ETxAgqe3mw8aTlZJF7lpTxsZQytjBT772YguZJ8jKbCvlPKQuUTKC+APBC2ZeQ+ejojFL
	 ZWJNG9h2wkOuiIWKNg5oUr97Ax6CPX4WB0/PYMUnudNCF0c3Nb2zegPksl0U+AM1fpd+n
	 2R8asQmYxEaZOOv8eTMhKhwdn+tsR7nzfgrjvVDXk1lyRNT1+jklukymFR1VoPSwGJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884101;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=QZzmK/JC/7h11V3r0hWUy/zb1BoJ2xhvdapz6J8sMak=;
	b=gPfOC1h/gs89uVV9nGD0WkMsk/VcYRJpbN3s4VOgjKPXoa/w8+tU2foLUVQW1ea26BC7
	 ypZv3fiHNzwQXUk8VzUb7rh9hLZVDD2LzGzgJfQVtN57fznwjpcI97W0mU4QxTWyUmkka
	 rreDJ3LK4qH/tH3New4HiVD9p619xjWv8S3GSVpCR0dtnT1ZthVWZIObKChLcLhnG8BA4
	 P+Fg6DyXYsIZqTwlN7opEPAdiktQB90FOIwzhEnSRz3/3ZuTH+PEPWsSUkcuDrxfKcYwu
	 Q3ut1tEiecr6ODhzvUPT3ccQsbh923MrvC0QfNNlwoJXL/clmBVfoGwFgNoq89bxw6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b="E3/2GMUv";
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC6F606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC6F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=E3/2GMUv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796884098; x=1797143298;
	bh=QZzmK/JC/7h11V3r0hWUy/zb1BoJ2xhvdapz6J8sMak=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=E3/2GMUvYdXXx4tXuLWQVVtncKnJpMiy+6extcFa6b7VF9CFywL5ijqrAmWFbphQU
	 jfCLU/Jv4dbeuren9N/O3wT8eLyR1PKQR5oi10mcnTcmuc66VIxJtJhHiDXJ5y65OI
	 k7Qn65MwQHEe/By+TwNqZPD5PZzhRoUvIij9pG0xGL68/3LoUBmIs/I9UBLzDFxHlx
	 Vo7/YhRM3Nq6dyPPDY1nRHTbeSrk+qJd4MqtYSFL/1Ya3zcGl1TWUPEQ+3KZJSbS+Y
	 VQvFCCtKKkAHnVWuTffJ+7D0zhNB8SOQl8cOaHTjc4X8NHDWiuM/NRZB45RbG1Tb3Y
	 xjSl2/uJle+ng==
Date: Thu, 10 Dec 2026 06:28:12 +0000
To: netdev@vger.kernel.org
From: Paul Moses <p@1g4.org>
Cc: edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, fw@strlen.de, daniel@iogearbox.net, bpf@vger.kernel.org
Subject: [PATCH net 1/2] tcp: reset congestion-control state when the route selects a new CA
Message-ID: <c583fcda07822f6e409c30747cda78289ac48ea0.1796812457.git.p@1g4.org>
In-Reply-To: <cover.1796812457.git.p@1g4.org>
References: <cover.1796812457.git.p@1g4.org>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: f0a0e380ef821528b039c681079e872269265def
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

tcp_ca_dst_init() drops the reference to the old CA and installs the
route's CA without calling the old release callback or clearing
icsk_ca_priv. If icsk_ca_initialized is set, tcp_init_transfer()
skips initialization of the new CA. When the route selects CDG,
tcp_cdg_release() can then free a pointer CDG never allocated.

Run tcp_cleanup_congestion_control() and clear icsk_ca_priv before
installing different ops. If the route selects the current ops, drop
only the extra reference and keep the socket's state.

Fixes: 81164413ad09 ("net: tcp: add per route congestion control")
Reported-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/netdev/DNASOXUN4KAE.1IJL3LGF4E1DO@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Paul Moses <p@1g4.org>
---
 net/ipv4/tcp_output.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index 043838d99640..fd78a35edb85 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -4159,9 +4159,15 @@ static void tcp_ca_dst_init(struct sock *sk, const s=
truct dst_entry *dst)
 =09rcu_read_lock();
 =09ca =3D tcp_ca_find_key(ca_key);
 =09if (likely(ca && bpf_try_module_get(ca, ca->owner))) {
-=09=09bpf_module_put(icsk->icsk_ca_ops, icsk->icsk_ca_ops->owner);
+=09=09if (ca =3D=3D icsk->icsk_ca_ops) {
+=09=09=09bpf_module_put(ca, ca->owner);
+=09=09} else {
+=09=09=09tcp_cleanup_congestion_control(sk);
+=09=09=09memset(icsk->icsk_ca_priv, 0,
+=09=09=09       sizeof(icsk->icsk_ca_priv));
+=09=09=09WRITE_ONCE(icsk->icsk_ca_ops, ca);
+=09=09}
 =09=09icsk->icsk_ca_dst_locked =3D tcp_ca_dst_locked(dst);
-=09=09WRITE_ONCE(icsk->icsk_ca_ops, ca);
 =09}
 =09rcu_read_unlock();
 }
--=20
2.56.0.lol.gf7de81456940


