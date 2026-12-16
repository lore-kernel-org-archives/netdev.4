Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436608;
	b=4lxkSzJVp4s6CX4qLqVaRJkA43oWtaloN91Sz4ZPuMNFY1r1ZVxeRiO4fQ6prEr3WYzm
	 XvLnU+KvCynzkT1rtZha1/YXVb89hHQVTsgObibdkoKbAUjNMWL8+oBZKAkom9moW/K3L
	 yKOAgJoROXXBiDW34/+XDY9JloREZ+MnANFlWLUxbP+QntdYyQVjRP3Zsx05afbCuWY62
	 vveIWuaFws9YqHRe/hTKbEQXlu1at7hUYXhoGkiSJcvw8NgKe91Rm5+hw63lMpsiwZGi4
	 dqgJcq6BkCJlVacwv9Rr0rVI83eypj6yUb+k5ufNjl+lvWfzkY8ICp7kdJHq6HVgwEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436608;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cxq5PJIS/g9KpzqRc+BHVBiTG0onwbLJtmXtcufUzik=;
	b=skE3djYJSSZGT2OCrBk8Ln9p4rE+2m1+HBzyjIsI+mrWzMUNpZf/dtHmB07vhDvYV+mW
	 YbmfaXZW2CmAiFH1f2PiHfOh5cxs8fxIAaHpFSIYFCj3vZBItNZkQ7L4tamnejCH2QuuK
	 3MekgGnYycgj/YIWPhH9GlFqcN/T6fI3oc4BKpwHJs36i39hHs/H8sfbhlxYnswSjPMAT
	 KPtUtsVWz6fdNQK/ViNeD7DDQ2MYSWMYxhggJcmK/fKFVe2B9A1ZCxjVZlY/vYPf3OAUw
	 F8psYxuF5QV13SOsRG60YZAAi77xipozLomRnFDwFrTxChouaRZs0MDpSxLvSonAc8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBe3GISG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D15B606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBe3GISG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEBD01F01569
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436607;
	bh=cxq5PJIS/g9KpzqRc+BHVBiTG0onwbLJtmXtcufUzik=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HBe3GISGtvFptSvLq9flgEWqfqUayJP+DqLCV2hSYYmjrhd2+YsxufvjzsjZHfP5a
	 Ho/P8pkSbB18j/f6FuJXcqq7Zd//DKXmnGtCSyISr1kByvkl73LUWCspj58R/4oCqD
	 Zmjo3U+ttPgsBp+kgxh3YSQuJltsECD7rAKUPSZp/QhnNfrYHzsPJvXmAbdSJdh7BP
	 FiIZbpX/aEq6G9A40Zz/xDQpJElq8Q4ZDCTtqiB8aADB08cSphgXkvjcdIR13bPyj5
	 pXZFHS/YXWURmf+yQPcmJGBTQ8IhNVhl6vHgSu7yWjslu2n3rmvf2Sd9a/Il00q6Rf
	 SkyoUxc3JxGmg==
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71ec031ae62so599621eaf.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:56:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGUODM1JDKoszdNgjtEvIKD03UB+Sjip36GSmdZRfxdx3YZRll6bx2oNuKu+LZwuOtGOcAL9QM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/drLW5XM4MQGRGtKYy4x8ko/UU7/QcteB373kMXV7UJvgKFVe
	k8BGyuxCryBpUw2W99YqbgdcDU4eIVPfLFb8rhpXWn4gOu3oZJF/PXI7TpwPk7WAsh/khYL/cb1
	tdEtGyICjg1PTkxs1CQm33DdGHGLyFak=
X-Received: by 2002:a05:6820:4401:b0:71a:ee76:d7cf with SMTP id
 006d021491bc7-71f65c59b77mr1962611eaf.20.1797436607233; Wed, 16 Dec 2026
 07:56:47 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210075201.78370-1-juanagusnicco@gmail.com>
In-Reply-To: <20261210075201.78370-1-juanagusnicco@gmail.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 16:56:35 +0100
X-Gmail-Original-Message-ID: <CAL4WiipHRi8Og7Y+Du0N7G6q-KJJ4h9vyAp5sjqgd04hFxHr4w@mail.gmail.com>
X-Gm-Features: Aa3M54r4n23GGqi7yYQvPXnH93UASLAu67SKG4Vqi4zWKNnpzm-jDvEf23BWtSc
Message-ID: <CAL4WiipHRi8Og7Y+Du0N7G6q-KJJ4h9vyAp5sjqgd04hFxHr4w@mail.gmail.com>
Subject: Re: [PATCH net v4] tcp_metrics: use SipHash to fix remote infoleak of
 client addresses
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Cc: ncardwell@google.com, kuniyu@google.com, davem@davemloft.net, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 10 d=C3=A9c. 2026 =C3=A0 08:52, Juan Agustin Niccolini
<juanagusnicco@gmail.com> a =C3=A9crit :
>
> The tcp_metrics bucket is derived from a fold of the peer address.
> For IPv4 the fold is ipv4_addr_hash(), which returns the address
> unchanged. For IPv6 it is ipv6_addr_hash(), which XORs the four
> 32-bit words of the address. net_hash_mix() is only XORed in after
> that fold, so two addresses of either family with the same fold share
> a bucket in every netns.
>
> A remote attacker with an IPv6 /64 can thus compute, without knowing
> net_hash_mix(), addresses that collide with a chosen IPv4 or IPv6 address=
:
>
>   w3 =3D w2 ^ p0 ^ p1 ^ target    /* p0, p1: prefix, w2: free */
>
> A bucket holds six entries and the seventh insert replaces the oldest.
> tcp_init_metrics() seeds the initial RTO from the cached RTT, so the
> attacker can tell whether an entry it planted was evicted.
>
> This primitive can observe whether two folds share a bucket. Each answer
> rules out values of net_hash_mix(), the only unknown, and since XOR and
> multiply is not a PRF a few hundred answers recover it. The attacker can
> then fill every bucket and observe evictions, each leaking 14 bits of
> the client's address. Intersecting multiple observations from 3-5 hosts
> recovers the full addresses.
>
> Remote net_hash_mix() recovery followed by remote bucket eviction
> observation was tested under different levels of legitimate traffic and
> with the attacker machine and victim server being in different
> continents:
>
>  legit      attacker    evictions         false or
>  conn/s     conn/s      detected          misclassified
>  -----      ------      ---------         -------------
>  1          944         214 / 214         0
>  10         927         2146 / 2165       0
>  100        864         22356 / 23576     0
>  999        1239        167213 / 286754   0
>  2974       1412        118665 / 809618   0
>
> Note that while the attacker must send about 10 times as many
> connections to capture all evictions, these cause negligible load on the
> victim server. Observing connections made by a specific address does not
> need net_hash_mix() recovery and costs about 1 conn/s.
>
> Fix this by hashing the address with SipHash and a random key, as commit
> 2ee66e948717 ("inetpeer: randomize RB-tree node comparison using SipHash"=
)
> did for inet_peer. net_hash_mix() is fed into the SipHash input, as
> inet_ehashfn() feeds it into its seed, so each netns gets its own bucket
> map. hash_32() is kept to reduce the result to the table size.
>
> Fixes: 51c5d0c4b169 ("tcp: Maintain dynamic metrics in local cache.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>

Reviewed-by: Eric Dumazet <edumazet@kernel.org>

> ---
> v4:
>     - update subject, shorten and reword changelog.
> v3: https://lore.kernel.org/all/20261120211711.75786-1-juanagusnicco@gmai=
l.com/
>     - add testing numbers to changelog (Eric)
>     - fix patch formatting issues (Eric)
>     - feed net_hash_mix() into the SipHash input instead of XORing it
>       in afterwards to protect from potential local attacks (Sashiko)
> v2: https://lore.kernel.org/netdev/20261117041029.80543-1-juanagusnicco@g=
mail.com/
>     - use siphash_1u32() for IPv4, a4.vif is always zero in tcp_metrics
>       (Kuniyuki)
>     - call tcpm_addr_hash() once after the address family branches
>     - changelog: explain more clearly why net_hash_mix() and addresses
>       are recoverable
> v1: https://lore.kernel.org/netdev/20261112064624.15245-1-juanagusnicco@g=
mail.com/
>
> Reproducer: github.com/agusnicco/tcp-side-channel
>
> I was asked not to share reproducers in public. The one linked above is
> the same that was already on v3. I have a version that can push to 10k
> conn/s, is more effective, is invisible to HTTP level logs, and keeps
> the 0% false positive rate (flagging evictions that never happened or
> flagging evictions caused by itself as foreign). I can share that one on
> request.
>
> The patch was tested on a QEMU guest. Addresses built to share a
> fold no longer share a bucket, in either netns. Entries are still
> found when a peer reconnects and by "ip tcp_metrics show/delete".
>
> The patch cherry-picks cleanly to all stable branches.

I am not sure about this claim.

The 'net =3D sock_net(...)' context lines only exist since commit
504bdcb8c156 ("tcp: tcp_metrics: use the socket netns, not the dst
device netns"), and siphash_aligned_key_t was added in v5.17.

You will probably have to send backports for the older trees
when stable maintainers ask for them.

>
> I discovered this bug during an LLM-based code review.
>

Thanks.
