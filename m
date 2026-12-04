Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796401658;
	b=XeKM7YCmFdqxC6V7joO0U5kJ4GtO8Qb/ESEgXSS7PhYIA9PJcN3xto4bBudYz9z/74yS
	 YDCUnHKZOf2s/huUCNnp7EsmFo+G1ZnCcU22sQFbEmasEDJwrUGBANaR7d/sxfUNide60
	 NU14zjnrJpDB8xYESUXvKxVVgjc/Vj7rMwZJ9DoRfcoYXypegSGaYpqZUxwrH1u2WfDG8
	 ZT1Ed60hGa0uT1vybafTg/o1JWd2foCoe1uj4FzHVpy7tXxg4rY9pWtx4UiaADtRf+ZOP
	 6MnStB+G/zMSZzE5wfCzr9clKgAJ0h1LPjhOyLJ3VI2K9OjT2y4qSAx1EfP+aB9WtBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gtqPpU00pxTfscVmdgYsa+fg3v829W+1L8LRemUCFR4=;
	b=1W+dK58DsjS3X6M4NknBoHKX89ouRcQaLrVpbmmcUGW99WplPpinnCO45MZQSpM1GhJj
	 oJJ1D24FcytbLkPeG7C4WwMq00Uy1U0szebyTR6L4ZsSkyd8mon5plp9jFoZOS7ae0djr
	 n/s1+JQzbZzuFax/7pHVMsCdgeZkp9o5+8LR2J3abIYgwkSQcNay//spm5z/xtLNE70kj
	 mR4rDCTnDhD4RyHWzbY3f2tE7HDCGA6C02AaFFDKXg5FOUMRUCwbITtQxzH0xage+PoPG
	 JL2J27MPcgKSqUvk5Nn7vzrsRJePHVmkf8uttyf3JMDNHys3kVy/iaeMSxpZnWa+Myg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nexthop.ai;
	spf=pass smtp.mailfrom=nexthop.ai;
	dkim=pass header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=gKMf2XRt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FA0606A332
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 16:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09FA0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=gKMf2XRt
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67c0bd676eeso781948d50.3
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 08:27:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796401657; cv=none;
        d=google.com; s=arc-20260327;
        b=S8qmBBeqHeGETK2BsJ97Y0jlsAiAf9tOhgw193T4ELXXDv1DmM4deDG5883dWBMIiN
         Qp/DzXmy3kEW85Cbe5aL5T5RV641Vo4ZaaOtLGfK2GdjGXegk2mJBzVrmh+446d+lMah
         TwrVYzubn6wYVml8Y4JNfBJco4DHspHZggymjFMSDO3WPft5BKBfJ7OS77aD9u2R1yIs
         1bB+hcCgwHTTlrh/kUQvAMBlEVpLA4ytq0nJmoSpmm5RiD3Wqb11/06ZIg0dz7wIVkBU
         kD/QZ+nHqgGfjz7xnggczcQesXuyftQBYJrT1VsmuxiQmuji9bcHsqIqDXlBq9Xu+wsW
         7R6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gtqPpU00pxTfscVmdgYsa+fg3v829W+1L8LRemUCFR4=;
        fh=T1EQeK3YW56a+/gnak6bUfMU33t2LLFhLo+72EwEeUE=;
        b=WkSOVi/pP+LENUH1rp0GCy0h48KtNpDFHKGMZpY9hrY1PC3007jZPC90Kk38sdaU3v
         bhH+PYhCNlrd5bE6lprfzvw8j1v/7HZnBQl5G5kPu7qK9ZinSltdVRd/bkSnEPJ2cYcV
         pXaLZE9SciAI0k1Yoc7kvMr0PyeoD/qSrH6bs1ix/+w7WiQSmSBXYWpG4Kn3zLdK39nr
         dgdM3RqUzvI6ter4VzUKQuDz0KCdYT76VMDE8FVs+HpaYbRPPDiYpNa2heSTKYTfzjOh
         /j5AYyN011SLb6wzN1LtbJNYCbCexnzz7UdXCBmJEmEVM5eqPD1Dc3Zz/0p2KIwSvmYE
         c/Wg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nexthop.ai; s=google; t=1796401657; x=1797006457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gtqPpU00pxTfscVmdgYsa+fg3v829W+1L8LRemUCFR4=;
        b=gKMf2XRtlkAbAude0bZg+OJ/PB+TFVYkX3zDVfLemfB9uropfQGF9y00qOR4jrgJCQ
         j3rrCChc3knZBVi92ofKf59alKrtgzy2J5Vz3NRXTy0kr4DFVkg3Q/UnXZmwFnCrBn+n
         QuOzYfOaTNnNoPa1W0NWXbcIjsQLThXscWDi5H/cF5ZC1R1vlpUHF9IqOPiXwOboe2vw
         MLr9mtXM1eX5gc5LjGVISKxhuw7C+RiF24h6hubaJWuNX1op7J0BAw3fqJa1CyqO7cVL
         XqOEMwsZuaCtaIG3x2IerAoOeAQ9vwAURUGDNtw5/1PHf8X/YDQ8z7KEFe7rQ8OHS2O0
         9OAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401657; x=1797006457;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gtqPpU00pxTfscVmdgYsa+fg3v829W+1L8LRemUCFR4=;
        b=vQYfTrnBp1DB3cwP/zR8QF4+arWSq/Nzqc/4MSIlmS+xKDyogjmb0XlYIer94LxDRl
         P7PU3vDtJU+S534+lnAXgZE6EgOrBNu8ed1hcGoiOmGzJSPWn7OpSdcDYDoJWLyZA8aF
         gHezseRBcDr2RPDQWK9gCDXwA3kINKL+9jv4JocnBoMob/TOA+aiaDRJK9pHpdD6qL7e
         tQHP0wIOGJt2wUvjNp6nbe1iIk4our1pQ0i3N6Nd48r8eQZIzwc797MAMtUg9iy0ci2U
         jSTOYC8YdzyNVBmNBcNzB+099HU98qR25uHW22OhsAMrdQdEs+5W7QoMnMVdFRk3q31O
         pGCA==
X-Forwarded-Encrypted: i=1; AL+hErHCq+Yr+ElVEzBwu9RGFxQf4U7D8yg4tZfs28hvpQBWrO2Dqc9t5MuefZieG5T9qwKiFX2Iv6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnZTBfm5Od+R33tfaqLvlPhmYvW/0MJtRoSJlSQMv+kqMkjESP
	k61pPH/pYJetNJAONsr0icCsWNeklXuArZpCw/DQb6igt1PjxDSLuNrOMgVTsOwWLFrYYXfIn06
	nEwE6kNGpwhp4VJn0WvF26kpW5j342dNWBYqbIeZEfg==
X-Gm-Gg: AZFdTZd7MLeq+1BIt6DYN99o+oM8OKk4qlnuEXyWXciqgiMD3u724djm+RmF8Dc/02e
	9QUQkZRgpSXIspmOe4/xKrUbKuhlpo/UG+6jSra4qApqIu2E11ydd11wmxUR/75YyZTG6o+Ib9M
	bXvFyWG74O6XEuaebmm7COZuQQSSKP3uKuXc4fQjmoLmy2guKxoZjiIj6zcj8cx5FD4c7Qa6R0z
	vKgXjfumjM+TpTozJLOnztXsG57AKZ8Sdb97bZEbIuvSCk9OtZN10kQa/JhAH9rw7s+7mc2PyW6
	nFlWVe+ldnZcGN4sGKvFrkvgmyMInOieEZKoShDez+Rc5wPC0EhFKyDKOrvwaIkEkpI27nmzY1B
	j+leo2ubkJtSMpNSIDp49Vy94grsWPzg4O4QAu4vc3oeUOZumEedAsqXeBcDdE4mlPCs1odzkT1
	C7gM3EuV6wBASz5A==
X-Received: by 2002:a05:690e:4012:b0:67d:ad6e:f90b with SMTP id
 956f58d0204a3-67f6ec5827fmr1371554d50.31.1796401656773; Fri, 04 Dec 2026
 08:27:36 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-tcp-l3mdev-exempt-ports-v3-0-f875b1184f26@nexthop.ai>
 <20261127-tcp-l3mdev-exempt-ports-v3-1-f875b1184f26@nexthop.ai> <willemb.ddd823353b4f@google.com>
In-Reply-To: <willemb.ddd823353b4f@google.com>
From: Kalash Nainwal <kalash@nexthop.ai>
Date: Fri, 4 Dec 2026 09:27:25 -0700
X-Gm-Features: Aa3M54p4ynK__tGeoH5S9A5WdrD325YALBQF1Umab1o-ij97gvTNv8rayDRua1U
Message-ID: <CAAv61uR9z2t7TTS=oobVcuoTupUD+pghf-N2k+r6kobhsXC97Q@mail.gmail.com>
Subject: Re: [PATCH net-next v3 1/2] tcp: add net.ipv4.tcp_l3mdev_exempt_ports sysctl
To: willemb@google.com
Cc: Kalash Nainwal via B4 Relay <devnull+kalash.nexthop.ai@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Shuah Khan <shuah@kernel.org>, 
	Joel Granados <joel.granados@kernel.org>, netdev@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 9:03=E2=80=AFPM <willemb@google.com> wrote:
>
> Kalash Nainwal via B4 Relay wrote:
> > From: Kalash Nainwal <kalash@nexthop.ai>
>
> > With tcp_l3mdev_accept=3D1, an unbound listener also matches connection=
s
> > that arrive in a VRF. If a VRF-bound listener exists on the same port
> > and both use SO_REUSEPORT, the lookup returns whichever is first in the
> > listen bucket, not the VRF-bound one. Since AF_INET and AF_INET6
> > reuseport sockets are inserted at opposite ends of the bucket, the same
> > setup can pick the VRF-bound listener for IPv4 and the unbound one for
> > IPv6.
>
> > This breaks, for example, a BGP daemon with a TCP-MD5 key only on its
> > VRF-bound listener: IPv6 peers in the VRF reach the unbound listener
> > and the session comes up without MD5.
>
> > Add net.ipv4.tcp_l3mdev_exempt_ports, a per-netns port list in the
> > same format as ip_local_reserved_ports. For a listed port, an unbound
> > listener does not match connections that arrive in a VRF, so only a
> > listener bound to the VRF or to the receiving device can take them.
> > Only listener lookup changes. Other ports and default-VRF traffic are
> > not affected. The default is empty.
>
> > This is opt-in rather than a change to the lookup itself. With both
> > listeners present, existing setups get a stable result that depends on
> > creation order and address family; making the bound listener always
> > win would change that for every tcp_l3mdev_accept user.
>
>      This compatibility argument does not justify adding a permanent
> 65536-bit
>      port bitmap sysctl (and 8 KiB per network namespace) instead of fixi=
ng
>      listener lookup:
>
>      1. The current behavior is explicitly documented as unspecified, not=
 a
>         UAPI contract. Documentation/networking/vrf.rst (commit b1165777f=
e0b)
>         already warns that with tcp_l3mdev_accept=3D1 "it is unspecified =
which
>         listening socket will be selected to handle connections for VRF
>         traffic" and calls out this exact TCP-MD5 failure mode.
>
>      2. No deployment can meaningfully rely on the current behavior. Beca=
use
>         inet_hash() prepends AF_INET sockets (LIFO) and appends AF_INET6
>         SO_REUSEPORT sockets (FIFO), the same startup order selects oppos=
ite
>         listeners for IPv4 vs IPv6, and any daemon/VRF restart flips the
>         winner. Worse, whenever the unbound listener sits ahead in the
> bucket,
>         the VRF-bound listener is completely unreachable (it cannot match
>         non-VRF traffic and its own VRF traffic is stolen). For non-reuse=
port
>         listeners, compute_score() already prefers sk_bound_dev_if !=3D 0=
.
>
>      3. Netdev precedent is to fix SO_REUSEPORT short-circuit shadowing i=
n
> the
>         lookup without a sysctl:
>         - d894ba18d4e4 ("soreuseport: fix ordering for mixed v4/v6 socket=
s")
>         - d9fbc7f6431f / 0ee58dad5b06 ("net: tcp[6]: prefer listeners bou=
nd
> to
>           an address")
>         - 8d6c414cd2fb ("net: prefer socket bound to interface when not i=
n
> VRF")
>
>      4. The bitmap sysctl leaves the real bug unfixed everywhere else: ev=
ery
>         unlisted port keeps the IPv4/IPv6 divergence and MD5/AO bypass,
>         non-VRF SO_BINDTODEVICE + unbound SO_REUSEPORT (sdif =3D=3D 0) re=
mains
>         broken regardless of the sysctl, and UDP (udp_l3mdev_accept=3D1,
>         udp[46]_lib_lookup2() when !reuseport_has_conns()) has the same e=
arly
>         return.
>
>      Please drop the sysctl and rework the series to fix device-bound
>      listener preference in inet_lhash2_lookup() / inet6_lhash2_lookup()

Thanks Willem, really appreciate your inputs here.

Ack, I will rework this series. I wasn't too excited about introducing this
exception knob, but I was trying to err on the side of caution to ensure I
don't break some application implicitly relying on this incorrect lookup.

-Kalash
