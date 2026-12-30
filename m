Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624983;
	b=NZ0rJCpqoyT9jAJi3GcIXECcectsci6T5y+RLYwB7ADpEUk3/WRdnU8Sz9yvEDJ0YsS9
	 ZIRseOsEtqyl+s4GDOM6Pk8eb3xTMy49R2GmTPgTQv9f02LYbqM4qKyEqUufdnLb3Utzw
	 w3HdSFp6wWn/nltmhYXrLW/9YN8u3jlhHmkuuPv81i7naii1Rrs0m+O/RT0rfqsTQsx6a
	 3CwrsDtigmTG9sczvjXuWw8ba+KF7t9vThn5MA4uelwvE/9RX+PQDUypmv0YfmW1fl+gP
	 3GLMXxS9dZq/cnj+GmeKUmqZXR2UFzyAx7CyYXCb5b/2HY2p72wCTUkWuWcvFYK8Ykw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eq41pfX9REHnOSrwidqGjzYHdJaevg4vYMUxBbtTwDs=;
	b=U88BbdTP72GMpF8Sty1RglfVYDus8Tp1MRjlOSgf/AhA4+DL2QcmJkEs3z3xWLycGh7Z
	 OyqY9vBEq5wjMUhNLrjoNWTihXFtHGnOssTukBfhu/dNgw3igAbMq9F05vn31MoH7Qm6g
	 HezzloW23PEOyKIOmf0Aii7HOkKRCfsN1NeMFp8pvcJ/TTaEBQMxc1ukwEsy2UJwgQrEe
	 IQQWapFt4SfP9JhbS1g8liaG30QYN6+v6hwFlceUKkjvgBK4KKm60gcBigc8Of89ixBUp
	 FuJCoxvV63y+7sJx3Qb2xq0MccAJLa8HFBPEwZljMk4WWyfmhI1IwirZisieYhFrjhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s78PJHuA;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C46606A335
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 10:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C46606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s78PJHuA
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so59954095e9.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:03:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624981; x=1799229781; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eq41pfX9REHnOSrwidqGjzYHdJaevg4vYMUxBbtTwDs=;
        b=s78PJHuAIhKx54Y7X9MTKG3Mg/ac8nWWcHscUfGx6dY54hI/yM1pJKLpz37sq/k99G
         /eL1CJ8m1xH1QYOuBzB3lVscyKe9TkVjOruAXwbh9Ndj6/As5pVSyf6em7jfGwfkFrpx
         Ebaqy+kT6RGHKGnTjjLNZs0AynHfaPiEd0klsjiw4b4145IQRHJEPbpASFDLtXDPmOOB
         1I26CRaEh3maw3+CDw13KKAO/vLoSIW1oPtXZnmFiKlMSGBBGou/4pO2l1d/Uesh/8zd
         cU9fL/14MKGWyI7ncARolkbd33IVK2ucXMMl+y1HY2pmMsIO5DH9HmvCc0J+ZhKZoszj
         SyJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624981; x=1799229781;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eq41pfX9REHnOSrwidqGjzYHdJaevg4vYMUxBbtTwDs=;
        b=av++Suefim/09XNb0RNgwZyFjmkKCyh8FKrY0HBFIkW3EQwcd2UnnfABu2PFOmORVu
         9ISu2uGgjzDVnvkajtkgz+ddxunhFEqf0QJ6UWwbsUmXCN0Bcef6+AEB0ISMZ4B/7FBG
         OARUew456+07ekLVMz2Pj7PF/3/ts36PuSPw0uJBBjQqaxJEZsrdw2nt31gm3S4vg0R7
         TTRmKICqwda5Hd2gGtLHnghVo/ml5p4LSr8fLJWDLz5ZUAiK621wzrTecN2HJk3Ufd6u
         KNVuqsGoOSPaq7Z3gEAIi03czQeb8FAHoB5xejag6g7Ss5IQm2zR3DpaEvIrV7vD+MH2
         R2/A==
X-Forwarded-Encrypted: i=1; AL+hErGlUtL8pCllLt3km9+3ITtwb+TPwP4ktfCXLxG74pagSPPr/P54hxgRWrOGH4zsX2I7aDHJ4Q0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaORtc4uuSp2qIRQd5AcRCWWPZshuCr/fmgAb24/jpeSolBWFA
	+aYJqs9oI2ny+hnxDZ5WymGkgejFJ6bsYgMXnlapSwiRQn0PrTeGqv7c
X-Gm-Gg: AZFdTZegHOkfbBwdNLHnPt3pJ3eivVWZnBYto24IkKhqobSeG6MkPGjJatkUsxpC0N1
	6CcyRWqFv4IchJ8N9I8PS4cAHfcr4HUfIjAivClXjIINAhyCk8oKcuRSAAjR8xXjB30BToDtIwj
	rTdCHxFC5j0m68miFK9Cc0mtK3lfqrvolvEPhuYBEnUd18BOzCPNfNGicFV1UAq8BSsuN5nsZOC
	a//SOMdFiKn+5tgl+O/ULAQez5OdWzEDR1cLpHHgUGkKds4IahTvSsLHrm8Zgn3K2+YA3VNhleA
	NnfSUaggZje72HgRP1Jb8zL5CmFbt8jMIRJLBZnEuznaqmfgGeHC5mv+9dIdUk8RdsiMJF6VC3n
	VZce/POl903Gn0oYre5Yn+BuXmeX30cUtAnBHgh/myfDk2ck1QokqVAP53KaiU/1s6cXKWNPRtz
	1xAZ7lPJzZVzEhWUlXvmD5oAxVg82+HYDy8+8TBriBxDFcq/iPTeO+IIahY+pSdKQBFF5a9dg/M
	CrFZAVVTE8LPG/QasQS0ievu6Awl9ImXd1kCb+5nPXNOYWyONH3EVZJxj6ZjMbTVCENXvTqkAmQ
	oOpaH0zM34aY+pqe2IFD3eGzf/fgDnp5T7fXlusSSWAIsWLdT01ITySF6Gw4t82z1gjoXfUvKS7
	S0g3v/HNOS0s=
X-Received: by 2002:a05:600c:350e:b0:4bd:b5ad:cc74 with SMTP id 5b1f17b1804b1-4bdcf85c52fmr422224865e9.2.1798624980793;
        Wed, 30 Dec 2026 02:03:00 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm779880165e9.8.2026.12.30.02.03.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:03:00 -0800 (PST)
Date: Wed, 30 Dec 2026 10:02:54 +0000
From: David Laight <david.laight.linux@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: brianvv@google.com, brianvv.kernel@gmail.com,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 madhu.chittim@intel.com, joshua.a.hay@intel.com,
 linux-kernel@vger.kernel.org, decot@google.com, boolli@google.com,
 emil.s.tantilov@intel.com
Subject: Re: [PATCH net v2] idpf: add read memory barrier when checking Tx
 completion descriptor
Message-ID: <20261230100254.0b176a3f@pumpkin>
In-Reply-To: <179805515025.179043.13007841585041018763@kernel.org>
References: <20261221194522.946791-1-brianvv@google.com>
	<179805515025.179043.13007841585041018763@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 23 Dec 2026 19:45:50 +0000
netdev-bot+sashiko@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>=20
> - [Medium] The patch fixes one Tx completion consumer but leaves another
>   with the same hazard.
>=20
> --
>=20
> idpf: add read memory barrier when checking Tx completion descriptor
>=20
> This commit adds a dma_rmb() to idpf_tx_clean_complq(), placed right after
> the GEN bit check on the Tx completion descriptor. On weakly-ordered
> architectures, this stops qid, compl_type and q_head_compl_tag from being
> read before the GEN bit.
>=20
> > diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/=
ethernet/intel/idpf/idpf_txrx.c
> > index aaa3ed3b744b5..5d43c68e866b8 100644
> > --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> > +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> > @@ -2247,6 +2247,9 @@ static bool idpf_tx_clean_complq(struct idpf_comp=
l_queue *complq, int budget,
> >  		if (idpf_queue_has(GEN_CHK, complq) !=3D gen)
> >  			break;
> > =20
> > +		/* Ensure no other fields are read until GEN bit is checked */
> > +		dma_rmb();
> > +
> >  		/* Find necessary info of TX queue to clean buffers */
> >  		rel_tx_qid =3D le16_get_bits(tx_desc->common.qid_comptype_gen,
> >  					   IDPF_TXD_COMPLQ_QID_M); =20
>=20
> [Severity: Medium]
> Does the XDP/XSK send queue completion path need the same fix?
>=20
> idpf_xdpsq_poll() in drivers/net/ethernet/intel/idpf/xdp.c reads the same
> struct idpf_splitq_4b_tx_compl_desc through idpf_xdp_parse_cqe(). There is
> no barrier on that path:
>=20
> drivers/net/ethernet/intel/idpf/xdp.c:idpf_xdp_parse_cqe() {
> #ifdef __LIBETH_WORD_ACCESS

Why is that testing __LIBETH_WORD_ACCESS?
It should just be testing __LITTLE_ENDIAN.

I'd also hazard a guess that using 16bit accesses is always faster.
Certainly for BE you either want:

	if (le16_to_cpu(desc->qid_comptype_gen) !=3D gen)
		return -ENODATA;
	barrier();
	return le16_to_cpu(desc->q_head_compl_tag.q_head);

or avoid the two reads by doing the correct byteswaps.

If the hardware guarantees to use a 32bit write I don't think you
need anything stronger than barrier().
Oh and current coding style requires READ_ONCE().

David

> 	val =3D *(const u32 *)desc;
> #else
> 	val =3D ((u32)le16_to_cpu(desc->q_head_compl_tag.q_head) << 16) |
> 	      le16_to_cpu(desc->qid_comptype_gen);
> #endif
> 	if (!!(val & IDPF_TXD_COMPLQ_GEN_M) !=3D gen)
> 		return -ENODATA;
> 	...
> 	return upper_16_bits(val);
> }
>=20
> On little-endian builds, include/net/libeth/xdp.h defines
> __LIBETH_WORD_ACCESS. A single u32 load then gets GEN and q_head from the
> same snapshot.
>=20
> On big-endian builds, the #else branch does two separate 16-bit loads.
> Nothing fixes their order: C does not specify which operand of | is
> evaluated first, and there is no dma_rmb().
>=20
> Suppose the device writes the descriptor between the two loads. Could the
> GEN check pass on the new qid_comptype_gen while q_head still holds the
> value from the previous ring lap?
>=20
> idpf_xdpsq_poll() turns that q_head into done_frames:
>=20
> 	ret =3D idpf_xdp_parse_cqe(&cq->comp_4b[ntc], gen);
> 	if (ret >=3D 0) {
> 		done_frames =3D ret > tx_ntc ? ret - tx_ntc :
> 					     ret + tx_cnt - tx_ntc;
>=20
> idpf_xdpsq_complete() then calls libeth_xdp_complete_tx() on that many
> tx_buf entries. idpf_xsksq_complete() reports them through
> xsk_tx_completed().
>=20
> If the stale head is too high, XDP buffers the device may still be reading
> get freed or reported complete. If it is too low, buffers that were alrea=
dy
> sent are never reclaimed. cq->next_to_clean also moves past the descripto=
r,
> so the correct head is never read again.
>=20
> The IDPF Kconfig entry has no endianness restriction. This branch can
> therefore be built on weakly-ordered big-endian targets such as BE
> powerpc64 or BE arm64.
>=20
> In the non-word-access branch, would it work to read qid_comptype_gen
> first, check GEN, call dma_rmb(), and only then read q_head?
>=20

