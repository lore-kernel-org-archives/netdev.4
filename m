Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656723;
	b=Z1CvUkCN0Wa0Wb+Y+8SdDgpGVaiPOg/JtOt4ZosezEUwPgLEhbLRpYBQiRxY1EG/UAyZ
	 GJ9nMBLMiHdGv1lfyvmAgVbOu7NYpBioLqsSOZN4kvQhm3e8w840n9p1hBEzzc4XoR/z7
	 I9NN9ABVJT5/J1pfzVdwJVCOp4ndisbTeMK34pdTPBIhWt7DWeqvBTNF/oQLrR6jw48py
	 7lCoFSmi/5oBrTMvvgaFbIKzMqO7s3uMh/a90GRNKry1sPVx/CtAetEKlhWEooHW0eJ2T
	 7ahho0xehIehhf6h4FEg8gMDd8AilskDT7g6cR5k0HX+8rae8A1sNQYVCUSGKV+Vtcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sv2Kj8tH/uLTy8n722xfgjDbZsljjE/VY3+hslURbWo=;
	b=PtE5aUFkW/Cbi2VAlK987NOKyqvcL6uSBf+Jzp/UGUdkHcAfyWK8Wdo27xLEsaKP7hPt
	 /XVvs+zhB6dgDfzP8hf4U2Y6PTTd/jYh7Gyy/qCR6zQ65ngB2EVLfUB3dQPBFyxXhD1jH
	 QXd0Jld7LuQj6tELmEmMWgak45XhUCUjEsOojCkj+W5JAx76LmsM49DM4gUqIv1EGfjhA
	 AXEm0OIZgvLGQQtg2X+PF4q48kbsaAREtcxXMUKFzA3Fg8dmYEJyMulIhjuWemGk1vq0V
	 +hfbc1hDXOICc9C/lAJabrLP2QjTnO5vraR5/BqKl4UQ4Tq/Yu9cMXbudnDv9R7UyIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C7IEt1gx;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E337606A684
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 18:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E337606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C7IEt1gx
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d3232fso1056225185a.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 10:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798656722; x=1799261522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Sv2Kj8tH/uLTy8n722xfgjDbZsljjE/VY3+hslURbWo=;
        b=C7IEt1gxjfw5qVisDOydCCYVRmev1IbWyk5gDy3lkHVvQ9VuaEvwyyJDvL/VolHc6X
         8Mh6iNFhj+39S9muL8MH36eDxTZfeAkte/WQXl90jz6ngfyMAeLXjxJ+dGQEYb7pTgg4
         aaaGJtrX06QKMLdi+qyR16YwGjJHNVaM+BKz6GNMXoOj+ga02CCB/WDn/QkwA6XSiw14
         iyRTk/ykP91WMyxTVrqMxn2TnqZ3+T6bjVRsckf4BjtHUSmimnZKkCq9Bpa/SiZ24+cD
         rLcT1wPo1dBSXNVzaou2VfLXdyGjWmwVR+ycZGmtApw0THdb27tVqKHzOzXG+qvbCmVV
         VVOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656722; x=1799261522;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sv2Kj8tH/uLTy8n722xfgjDbZsljjE/VY3+hslURbWo=;
        b=2X1NVI3wRqbjmPSd8Y9OEt9UxPI9ifkvXfy9/gkQXiHWFAmuhR3+pW1kgjRDCwPvKB
         JirKGbAkkWLVyHP9uGj/j6tnuGyS0obJJ2vdISh/GYtYJWZ4w32BL2f/AKi9fF42W2zw
         K/WynHSjG5YtC/Hg5peVAcZULn0PR/yoA7+yrslRmLo7QvnNUbpY/xqQA8kGmLcVIi7D
         BM5LDy3naUqfZVmqSjZa8OIRurExximEZZv7dBPGJHZsvS9CUlmd5txV0X+Rk1kZu7nw
         bDSDBxf2IQdq5QzpuOqzE4tejwdkHAksMoiRYJAsU/HviznMC0C85T0LQOBUEP1tWavy
         7NWw==
X-Forwarded-Encrypted: i=1; AL+hErFUTFQbobUqaetOuRb3k2L4VLe9ivLpmLer0ZR3Bf1kLvS/2RL+GvNjMThLUYk/A70pKPdTNaM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9ROhc2y6brJOH0VMrn8lZ8zSj2C+0ZUKBzzwjMOHxoRLIr7js
	JHL3c383s6jccVdkhppX1bDpvwYxF2NdBxvKg3HleX4hazhQiGZkPQoZGH8X7Qi2uJPmQYldrsp
	IFBCbmR3UAw==
X-Received: from qkkk26.prod.google.com ([2002:a05:620a:7fa:b0:94a:cf62:b883])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:410b:b0:95c:5f1f:88b2
 with SMTP id af79cd13be357-95c5f1f8988mr3094362685a.27.1798656721802; Wed, 30
 Dec 2026 10:52:01 -0800 (PST)
Date: Wed, 30 Dec 2026 13:52:01 -0500
In-Reply-To: <CANgPUi2SoikKG=_B4d2CfpSbVsan2KnpL=RXVGV7Yk9QYj8GEw@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221180854.2398402-4-bestswngs@gmail.com> <179809259157.179043.1785032580392231265@kernel.org>
 <CANgPUi2SoikKG=_B4d2CfpSbVsan2KnpL=RXVGV7Yk9QYj8GEw@mail.gmail.com>
Message-ID: <willemb.aaf6b7aa12af@google.com>
Subject: Re: [PATCH net] gre: derive GSO outer header length from GRE entry mac_header
From: Willem de Bruijn <willemb@google.com>
To: Weiming Shi <bestswngs@gmail.com>, netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	netdev@vger.kernel.org, co+e2314469e27fe82e@bugs.sh, xmei5@asu.edu, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Weiming Shi wrote:
> On Thu, Dec 24, 2026 at 2:09=E2=80=AFPM <netdev-bot+sashiko@kernel.org> w=
rote:
> >
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [High] The fix covers GRE but leaves the UDP-tunnel sibling with the
> >   same bug.
> >
> > --
>=20
> Hi,
>=20
> Yes, __skb_udp_tunnel_segment() has the same issue (fixing
> nsh_gso_segment() alone would miss outer NSH). I sent a separate
> fix for the UDP tunnel path here:
>=20
> https://lore.kernel.org/all/20261224130228.2545831-2-bestswngs@gmail.com/

Applied both.

In the future please bundle such patches in a series (but indeed as
separate patches). That helps establish that no such gaps remain.

