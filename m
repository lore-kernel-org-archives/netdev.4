Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691565;
	b=AwZhhfeCdiarjX0v6FcjQDQX82JzJQiYLvsPAu4vG2N3YskYP4u5dqW58uVS4A11K8Vy
	 vwXfirzCz6J3pjNLePQ/8nqu4XkzSBltMFOFDYw1BeNDL1HsxN0GJrhN3jIDqTUsLo4f/
	 ATESldxKtmGiSoX0Bz4V4lVLOEb4y3WoG2sb6jHKmnjHIoIQeyuo422oQixKw30DhREey
	 oo471NLEg7c1Hi5RiaFA4x05FGhz5EdMLcfah872mQjFa50nez+IAPp+nIJs9GLQDsIsM
	 qLc8noiUsYc1THf7O4Pz413lVPqvycjDnO+UHkyOTeLdqp8rh6cXYhl2FvmJGuO00aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=IqoD+3dZVaETQDK7hLdAMOFAnNh3rY2au01ov0Dzqn4=;
	b=gTYyzzcuYxZUVbNoURK/cSarWyMlaevbW7YR80EstG4wBPkMCAoYmvqLdyacmCsYhbzZ
	 91ZOdxwYWg8H3NaPmf0brxw2B1q/8cxZiDIfRgUaSNa2VXB8pUVYhTHUfNgSoXbvydGzO
	 6+m1x8nzRYY0JdTom0JiqUN/szFXcwYjCKvXkTwXxq8SXp5Rbbq7mOT+bA65fopMsxZgi
	 BUN4K8tb6EYvQIuz/fCI/Z7VT1ldn4NPe25HJhimnufNN6kRnuI62KITxUThW9TwYhNl4
	 Ksq7WzWcFNpVy4pnXho1N/CsmFb/2wDvmlVpA1MZML7I1JN6Nv8FXLgCOJEuSbjCM5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tS4E4unZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0B1606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 04:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C0B1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tS4E4unZ
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b91ed58f1fso65183207b3.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 20:32:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798691564; cv=none;
        d=google.com; s=arc-20260327;
        b=EcMS5aZQgCXCMfezEtqtK34Pxf7BQHHAP+mAg0Z2Q08cjFBaZRgt31d+mtIez8LaMe
         tNBqe+wi2PB49PEHmfCZCJgUgTEULOLl4Qu+L3/2+b3DKewgUVOiqRubgWHl/DLxfRXn
         3ghdqaSw5ZjQzgd6Np9XpMpAO2CK3+XCgiVkuCNehvQSvKaW8jfCgJ0H15r5SWMH2Y+f
         l288BH3vdM061SS07TwF3n9Jb4rXHh1E20JHv0gIZ2N7LEoQHIURqSQB+trFKo8NGZKR
         XCecixM5ELW7jd8gbCIrZSoKaOkaM3aidRWlcK4/9/yuZ4TthXHWAe3hRjtKaf1yigQd
         x6kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=IqoD+3dZVaETQDK7hLdAMOFAnNh3rY2au01ov0Dzqn4=;
        fh=lkkpibywTabag4AYesnFtmfa920MAFnQ5oKPQ5ogvQQ=;
        b=DLmwPJDPP1UVgu0gHDYrDZJUWZPPZgCElaqH4pEyUaSR4YCc72IFSdfGOLTf9LlMc3
         A5cFWGTYweqr3MV9ri3bZ/iCFb990phoy8/YHaJ4MKGtTRs8VoKqH6o46++2yG5hKWFE
         CWQscaE77+TJ4f5o46m1hwWALUhcZcRqVnfl8qIU4eT8lSLMkat/hCWqirNZaknZbXLj
         rI7HFEaFfs8eDyU6jDJZCfuFVuDxhxxDy3lk+xJ7PZmfmfF+lJdVzZBgSoBGuQX19MDe
         wg+eOL0DyHnrA+RAcsDymmbRiq/X7RVybPMdybaXKaH2Zw/RS/NeBs3XwCNhls9Fdngw
         s3IQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798691564; x=1799296364; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IqoD+3dZVaETQDK7hLdAMOFAnNh3rY2au01ov0Dzqn4=;
        b=tS4E4unZPJj0Cl4Gf4GV+HbVilSc8sIdx1E7F+O009DFr/m5ydYwrOj5gs+dRhor2O
         QtaXsH+QR4EV68JsvyhYyKNrTUpMwy1Am7PFBBkK69cwE0C0rlLul8/wc71sVmodCQ3c
         DIvv3WpCW6LwYN5ksGD7ZfC7ucql6QI0CFBwMdGxW4fFKWcqC+TTO+HDsJU3lWkBT5ki
         zPTXo5JRARpAe9FHcd20ChUKs8xRPW6pQGn9miI66lPg99CVJFeERKduRy8ZLwlHq/k8
         4/3h1+NR3eN8HBB4uATLoae+K3IQCUEMCG4+SbJIfRqJvCFjsoQZ1FF5V99PIVlHwmM6
         uWHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798691564; x=1799296364;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IqoD+3dZVaETQDK7hLdAMOFAnNh3rY2au01ov0Dzqn4=;
        b=j/CQeSFAQOr3L8kwfbGV1q7otqT3jj7Tk32KXfF4f5Q5D6asjbHEx+ylvQzf0DvFCG
         CXGTxaxxqWNNheZAj7dI5a4eoGIbxz2IN3N7eJrtrmZL8ohijRacW66aI8YevqKK9UR9
         nLIHiEtYvPpcuDAD3abtmWz3CA7Ywe5S5+1BVunt3ZZrEv1DHjd32TJGu/F8nV+3Ma1l
         0CTcBAYDsqyUKxEQWZrctYJX0DNSFx3WueipslpEkOsORVgAABi3eHkzHUt12xiFVByf
         hoeAIAJ4kw9jptQ+wJF4a1f0BlonDZMlARP9zjxHwB2DlVMqw/sj6iugBXVCaavguQ+b
         Rkrw==
X-Forwarded-Encrypted: i=1; AL+hErGDdGt4LnfHThHS48JzKjW4juahKQXTvuxS+GRO2QIBxBlW00aLgSj1WJ7zOfQ0Oas7DZgE6GI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4ZlIwsQA2qtwQuAV5XNxj1AFcqdhnVFFmsTFXSkxZ3vQsMvP+
	nM6Rw9UhSRwVC7t6q+6ltUjMiO/rwhTBp/my2N1xfmyGsfKdjBTs4+f721eBag6OUviSwLyVrvl
	HzWt8tSxGhXvzVv1vgvufoxD+2D16610=
X-Gm-Gg: AZFdTZcCylhnO9xFK5DkGuWfgX1uuNAvmgBexPuz3OjmeY9Z9RgmuQpiGzcW0CN0Oh1
	/40kCgRfiUB5F6A1JtsCJcUEcvDe15kAHVcy0A4Qg+hzIhWpXK6vcCh4u/DPfkhPFG9S63rFVRD
	tbTqdn6/E+irTd5xTCTgjahK1PrRoiQAK0CvFwSyy6Lju6f5Tb9sr0qetylK5G24kYBuzzkVcRp
	Ha9TAl751xjciO4BFTix1f5wylJ4TdORXXJA/d/F1DeTA5oh5rjALDW16GSjZUoySCk/dvlrm65
	Q/IOa9FkCyjb0xrnnZi/cO4aiT12OnZ/4T1jGnG8Hoj9vPh1R7hMzqrRyGREH+qs6zAmk7KM1ux
	zYzVoq2mVhOVujW6HHr1ggygIqOOGvF7MGegFOu5AFW5vGEaqEW5aK9knpJXw3enUYopAlYUkHA
	EhCJC4dyJkUiA4vBuEmZFeYUoh1HrTa517KHBHlt2+cyIqiH8SvlD0gWnZpV1FOmvlaniW66Iqt
	rBqt3dX0cQRvBxkrog/WoGRGBM0w5CnBYNJlOB8I0Nd5A==
X-Received: by 2002:a05:690e:a46:b0:682:7f89:45bb with SMTP id
 956f58d0204a3-6827f895593mr2040726d50.104.1798691564036; Wed, 30 Dec 2026
 20:32:44 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 22:32:43 -0600
In-Reply-To: <179860588099.3287.537947483751780316@kernel.org>
References: <20261230043921.479-1-luob87709@gmail.com> <179860588099.3287.537947483751780316@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 30 Dec 2026 22:32:43 -0600
X-Gm-Features: Aa3M54qcvkGYGcXH2Cj-HrnbRe2EHA3tuOx5YqKuKOIcir6deZGBdaSAHRgJWR8
Message-ID: <CALa7h7ESGZnywn_DNi_qErFHaDX-UoiLXf2aDNEEhn_OrdqXHQ@mail.gmail.com>
Subject: Re: [PATCH net v2 0/2] tcp, ovpn: generalize no_ulp flag and disallow
 TCP ULP stacking on ovpn
To: netdev-bot+sinfo@kernel.org, Bin Luo <luob87709@gmail.com>, 
	Antonio Quartulli <antonio@openvpn.net>, Ralf Lici <ralf@mandelbit.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Sabrina Dubroca <sd@queasysnail.net>, John Fastabend <john.fastabend@gmail.com>, 
	Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Simon Horman <horms@kernel.org>, Rishikesh Jethwani <rjethwani@purestorage.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This issue was found through static analysis and manual code review of
ovpn's sk->sk_prot swap/restore lifecycle against TCP ULPs.

It was reproduced at runtime on v7.4-rc4 in a KVM guest over loopback
by attaching an established TCP socket to an ovpn peer, installing kTLS
via setsockopt(SOL_TCP, TCP_ULP, "tls") with TLS_TX/TLS_RX keys,
sending a payload with MSG_MORE to leave an open TLS TX record,
deleting the peer via OVPN_CMD_PEER_DEL (which restores sk->sk_prot to
tcp_prot), and closing the socket.

This bypasses tls_sk_proto_close(), leaks tls_context, and reliably
triggers WARN_ON_ONCE(sk->sk_forward_alloc) in inet_sock_destruct():

  ovpn0: deleting peer with id 1, reason 1
  ------------[ cut here ]------------
  WARNING: net/ipv4/af_inet.c:162 at inet_sock_destruct+0x5d8/0x7e0,
CPU#0: ovpn_tls_qa/95
  Modules linked in: ovpn
  RIP: 0010:inet_sock_destruct+0x5d8/0x7e0
  Call Trace:
   <IRQ>
   __sk_destruct+0x76/0x6d0
   tcp_v4_rcv+0x333b/0x3d00
   ...

With this v2 series applied (generalized tcp_sk(sk)->no_ulp checked in
__tcp_set_ulp()), both stacking orders and concurrent attach vs
setsockopt(TCP_ULP) races are rejected cleanly on both ovpn and KCM
with zero KASAN/LOCKDEP/DEBUG_ATOMIC_SLEEP warnings in QEMU KVM.

Thanks,
Bin
