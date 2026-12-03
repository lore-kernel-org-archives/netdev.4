Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310294;
	b=YZjoXzZjnc1+/IJ/XWBxgcbDvAufkzDzdZwV4Y49L45PSC6MrOePFPTO8cKGLQBneOgF
	 q3Wdcxxtx0AZEX/pMFvctq4QoOmmwK9k1TJkzzJPTlnMr9o1yNbJHOAs0Hi0/fFneWzy9
	 PmZXoBtetzozz3MzCm+M1HiXDU/iZ7w96IS5I9jT+Fe+MqT7SmzbzM/LM03tL9bNf+u1V
	 w/GX2tqgy+LaxAUPBMi2bp3hgJVRJCkA0fS2gwjRMnvCipHGCMCSXK6PIX4+crKP53YXQ
	 aD2yBDorqDW56J8FErUYlb+RD3+EbeJYkdecuYF9zbLfcxpiVGknvi4EpN1x+fm0iaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q9+A+gVgfeFjYyVS88F2XNlzJC46Sgqt3k3uvJCc+Wc=;
	b=uP0hKXKWetifxhKRD++09IqlyRllfbu5sk0LF00GyjCn4/xsEN6N929feVMCp9KmJUep
	 nw/gPg8Th3EA+zHfPxRedqhG/hVWL9pkujbZenQRUKEVOAnTveMB2OirsaC0OvzZIvZWJ
	 1l5ki0sIHeDmYlmff3RoCjLpwsACdAkzYNjkoN/kJG67BGqI8a50Oqp+0+2MnopGo229K
	 QZTEOCP1QRh9bjsTrDtR8r5EBhmucz5OgwOt47gJZ2RgU9NYUnFJsHFnv+EA6vbt5j4EN
	 3cS9VXjpQGZ/Em+UXd6Ou62xmBM5RJMNViDDP4GuN7PqRv2kmcoNmjiezbjvTVIw0ZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwGkblKd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA3D8606A32D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 15:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA3D8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwGkblKd
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c365b3a5f2so2175636e87.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 07:04:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310292; cv=none;
        d=google.com; s=arc-20260327;
        b=qSlCoAoXgHEdMQG0MJpERAQig/c+/z1Wk96xaVRJjHipqhkNbM8BvS5PsQkHvScoaR
         p0uvNYy7RlM6RxMVV39m5YPov7krV6+A0Ny/jFuIVRr0EJmqPEpdwGxP7Lcg+C+5yREN
         ph+cxU3Ms9eT5c6sWopLzRu/NFYWGUeDw45u61J2DdT4yMLrOv2X9Qm4ie7UMXXGjVQI
         bvwSO9ilAI5jwMZHwwmC7PF176KIfT+gnA9vSG6oiDTqSer13Gw9HdhFu+pjdZLSbAHh
         MU2xC0a9R5LNTzSTZLIBsM3pJN31RFnv51MTVrP1zlT/v1mkDDNGLo/3LSs4j9+sGf8L
         LJDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q9+A+gVgfeFjYyVS88F2XNlzJC46Sgqt3k3uvJCc+Wc=;
        fh=5UHWaSSc76GnGCxkmhrcaqVRMdwUfbpRqkx60t5Uuas=;
        b=c6KyfSpssfNPV8DoYwTFmPpq37/XvrbgOJw7eGq2lsNVJTVbg6cRMpSKoXX/Gr01Bz
         Df6AdElZ4DUvz27ltH5r1MDrkXK06f6WQFSGig9eyigjqCTP/lZFr1QrkOWC9LBs9zZ5
         Zr6IM9yqq/C/f2g3kHgTR++nQWxmUeMBdZhDoOEVf9/BX5uvFzCRGZa0FKuqWHft06fX
         dr097Cox9gg5NgtH3putz2785iC/bY5xZjFXxQxZRK7kUUmSlQfjPH2z+cPcChXcsDxB
         Vs3HOyQK3HC7DqZb7kkdoJp8vCKFzATzi/D9DXcGM1HgBeNT5JcUmndsqk2Pogmms6j0
         zC2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310292; x=1796915092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q9+A+gVgfeFjYyVS88F2XNlzJC46Sgqt3k3uvJCc+Wc=;
        b=rwGkblKdohO3bbnmNEoQoDUexi5M/gM9h1nVHQlOwxS5O8MM7S8S7ya3d5UfG5NF4O
         1WKDF3O8sfo3Cg1C4SDIG5dGPKQy4dXQATm6qoMraVUIgx7ZqfXdPybXtdclWGjwJXc9
         RroTO9n5fAHi52a8YV4bxOz119ZBNLqGDD2qzsa2B/grZ3lUaq1/aGtb7wGcwD2qH9au
         0d1hGJta7GWMm0CGR2U28yjNXbCo0f3AbZ9VxNTRWD6fTuzPyYcz+XCi4kmZDYZxYLFC
         clj+lw4/cV55hYrAdvakHq1yqhNFKJMKwZYWP/GYxGcClC4RccCoSEQeGjZBd9ppa6xb
         GJ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310292; x=1796915092;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q9+A+gVgfeFjYyVS88F2XNlzJC46Sgqt3k3uvJCc+Wc=;
        b=IVallWOCN0wZM/U70LeNqSPWJQEmOWgFo4g0GpNkbrZ6jJ0U/vmowk90McF1caHGkE
         Qze+pAnCrAqSR3pp7z8ZTB89jtjyEFtQkGdqAktDADRy/sSp5W3SVi3+TqeHGbTz6NAe
         KJUAlc1+wuR34d3u0MpmF56LuUd6dCw+ApmGvzclDneKfBVOGuVBm1VkWG5BbNgcQYgr
         Yf4CQcti/WTtX/+PyyNVZGe9Z6ioRjUzy0BzDBkIzdG1/xItcn6OpHU0jA47QsIgscxt
         CAE3XhI1SRdv4wuto41kCRDvtotUJh0/K7LtsdnbkszB4ejKMic/UZvsVM4ccMlDOiRe
         sS+Q==
X-Forwarded-Encrypted: i=1; AL+hErEO4wFU+krQQuK9keO3D1DmwY7kMlHWcjT4/l8o/3WbR5XcUBdmVLF98z23AhuLDjPFObeT14Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3yxzUInR52/O2bnEgqWlpiCOuQEv7Z44H67gA+kWfkpOogY1G
	M/g/Ina/RqqWsv8MVFcEZp8/bNz3bZaGyEqnCHcAJj2TsUZzSTL+/tql1y9sg3wLV07euy9JwaJ
	Cvfh9suWA0BmwPyq75Wd2/kURZPNKb/E=
X-Gm-Gg: AZFdTZdNrcnedZ58gVjdaPJoXMJX9QZr4PcRuSgBg1A7v3ta6eY2LLSTUA4EQ9wrJq4
	ZkYPZYXzVZnNP9q+XqoxDdrpu8Q+UOU4FB1z8zEFODHJSrwbwgWRfoLZ0xrS2lnwVP0lXZrpz3Z
	+4ppIb9QxANIgixjYL4uY2NZvu0wMo+906ltaN7p53H67Mpt8Fmvx7zQzQE9gcLStb00u9Nwdd8
	Az0rrHLozyDISEB5MoUFwW+uaai+2tA5HD6zeoRRDCZDWXJbW4mGuPkFF5GVEKg8OEOUV20JTpp
	INcxTk1QNbMC7IK+jlR+tvGkLggAETWWlrQMiSoqwNlUZT9RU+uXcLi7RFYrhxWgedEJgN/Pf3o
	NNCO8Mhg6/tlgK1IFaQEgdJUxaltd7V3+Vuyb1edcDojLXSVpv/J/uwOBBNg6SBB2XAZ024U4tM
	SW1/wP4+av0OKWiS5mFnzU1xkWe0T57iAIFE1aPWe9voHXER/8aA==
X-Received: by 2002:a05:6512:3a81:b0:5bf:b27e:3fac with SMTP id
 2adb3069b0e04-5c1bc822487mr15397535e87.57.1796310291614; Thu, 03 Dec 2026
 07:04:51 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201075731.36746-1-kerneljasonxing@gmail.com>
 <20261201075731.36746-3-kerneljasonxing@gmail.com> <871p7y36y6.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <871p7y36y6.fsf@all.your.base.are.belong.to.us>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Thu, 3 Dec 2026 23:04:12 +0800
X-Gm-Features: Aa3M54qr3nT9FIRbsyC3lVTA3FFMG1SO6Rw8mFHuipANAEsyuyaph3sN4rRWJW4
Message-ID: <CAL+tcoCwAO7A2R0RSHhcgDp=LQPRaqc_7xY-i-jABoWcq+yD_Q@mail.gmail.com>
Subject: Re: [PATCH net v4 2/2] xsk: fill in header offsets for TX checksum offload
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	netdev@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 8:05=E2=80=AFPM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.=
org> wrote:
>
> Jason Xing <kerneljasonxing@gmail.com> writes:
>
> > An XDP_TXMD_FLAGS_CHECKSUM request is turned into an skb carrying
> > CHECKSUM_PARTIAL by xsk_skb_metadata() where csum_start/csum_offset/
> > ip_summed are set.
> >
> > However skb->protocol stays 0, the offload never actually reaches
> > the hardware and checksum ends up being computed in software:
> > 1. harmonize_features() strips the checksum features on devices.
> > 2. ice_features_check() rejects the frame on NETIF_F_HW_CSUM capable ic=
e.
> >
> > The frame layout comes from user space, and request.csum_start is
> > already the offset of the L4 header from the start of the frame. It is
> > checked against the L3 header length found in the frame, and the L4
> > protocol has to be TCP or UDP with a matching csum_offset, so the
> > transport header is known exactly.
> >
> > Only the L2 length has to be found, by parsing the Ethernet header and,
> > when present, the VLAN tag stack. skb_header_pointer() is used for that=
,
> > so it works for frames whose data is not in the linear part of the skb.
> >
> > skb->protocol is set to the outer ethertype, as the rest of the stack d=
oes
> > for in-band VLAN tags, so skb_vlan_tagged() and vlan_features_check()
> > keep seeing the tags. can_checksum_protocol() and the drivers get the L=
3
> > type through vlan_get_protocol(). The mac header is anchored by the
> > previous commit ("net: reset the mac header in __dev_direct_xmit()").
> >
> > A frame whose L2 header cannot be parsed, whose L3 type is not IPv4 or
> > IPv6, whose csum_start does not match the L3 header length, or whose L4
> > protocol and csum_offset disagree is left untouched, so
> > validate_xmit_skb() keeps deciding between hardware offload and softwar=
e
> > checksum as before.
> >
> > The patch is based on Maciej suggestion: 1) do not rely on mac header t=
hat
> > probe in AF_PACKET uses, 2) use skb_header_pointer and walk vlan tags t=
o
> > inspect the accurate location of each field that existing drivers
> > possibly use.
> >
> > [1]: https://lore.kernel.org/all/arKm5gCaERk6MaGA@boxer/
> >
> > Fixes: 48eb03dd2630 ("xsk: Add TX timestamp and TX checksum offload sup=
port")
> > Cc: stable@vger.kernel.org # depends on "net: reset the mac header in _=
_dev_direct_xmit()"
> > Suggested-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> > Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
>
> Thanks, Jason! The skb path is... tricky. :-)
>
> Reviewed-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

Thanks for the review :)
