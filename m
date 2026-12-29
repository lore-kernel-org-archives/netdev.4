Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798587598;
	b=dKe6eV2WbeJirHyvWqRJzKHxNr6nyFl9WibBS9i8qCxkqVCQMis0rDO0a6TmQGZNSlfS
	 RQ3ErxwJlvv2n+LFOM4d2RCE3MGoR7zQeLlpGNikm11svdV+cZ+I6JmtuV3w77YTc+DsJ
	 jXLT6UWUM1hRoYy+6H/6L/qEd8MU4bSoz82k3ygzIbLa+3fIhNi5CRH7vkg2JUjkcGeBG
	 0TaHc6a3rlPnbUgRHug6Mlw/vZU6YVYOzUugriCIF5nn2qkzUy/7j6A71mschmcLIlRKM
	 Z0mbKR2+BfXECQUg6kX9VhZbnl1wFjO1HLaPN3Mg8gouaXXMtx/0IHGoEEMTnEVcQ6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798587598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=fotnwohOeVCo3+6DIV0WXyQdD0ly7FIWYwFsFaFzGgA=;
	b=isTRiDK9Lu2ekM8o5hqLlVJ4oOrhvvvc32+iavGk1ZndcXrQI7UwQrRj4UFnSoA3U5uR
	 rqKn927JmrgWbbBKFMwbqEBuz2QnqvdGJ3o9LOxjJeSc8/iPuvjlniKNdnwBMDxFXFI6X
	 2+7pRg5JIQwq+gl0seWYLUb/1z/CYl1lN9NKa/t4ko60PPyy43uigE2nN1Yw1esthtAsT
	 Liwm0xXjHWpsP38W9xXmW3Fx0Q902A3LZo6nZVQOhuTcsHxlVGM5tDJyh78O1gkpDinnm
	 cS9zA0RXGIAkmnxVH2jZeBLzTQG/plNrCm8rloYHOdVAa6ZBTeGaVWYOWJ5P12xdDNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hACEYfuI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BC8606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 23:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86BC8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hACEYfuI
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f738ca2c22so39981435ad.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 15:39:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798587598; cv=none;
        d=google.com; s=arc-20260327;
        b=QTkKkuWu8/1dDllriDk8rhZI6QOz8SoBDtSyg6JILoSEg9AlckN4zMSqbVy8B83W1H
         Z90LdfPmc4XXfO6sECoHfnJVCgwNegzryri3vFggMIckOjZxF9+qKKFZ7X6ARWA2Hq/B
         TfRjQtdFEgcVY54F5UvUse2I4fKzh37dCxgbfobiO6bWPAYkFJdaxHpwl/uKOOMrWD2H
         bKCKI9cFF1V2qyhp/DjTEdJBsZq9Wxei1ghpeCyiw9VCo007Bjs/102dSdS46ouGogK5
         +CKLnCZqJojQiSUhz23vZOtzxE3IolkF0RL2Ppttr97nlZ8hTkH5CAYEyXfqUgaCsor1
         huag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=fotnwohOeVCo3+6DIV0WXyQdD0ly7FIWYwFsFaFzGgA=;
        fh=Nj4Lc35+EpzVwrYD2JRQnEH8lGUpPXRiz5fxjcixnKI=;
        b=qGcMWOgnKHrYNZXzteCzdNXB48EPAQVu7Amr/Qr+ksObBEQ20bGa1e+VL1bBA0Um0u
         yiFkWvSB2CT+kHiK0X0wVYFsa8Jmm59TguedXnc8WBMbUTSuDksCUNvyg8pVdBL25p/e
         5AhUjPpl1WrPfHBusgbghiQobQahvvBsotnhO7K5PVGIi+b8VF/UtZQYgyd+HM8wPTpG
         TiyOIf72JMcAoPwUN770q7hZxn0xdBNlgiTab5BszrAFFmN/Lpoukjz9vf+b2GuoMr85
         C9nObhj0zwROr0MynWiy8fbmFc9Rj2ldW/KSstTc1MCkJmqvq/4AvT2PutsjlDt7VPj3
         WYSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798587598; x=1799192398; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fotnwohOeVCo3+6DIV0WXyQdD0ly7FIWYwFsFaFzGgA=;
        b=hACEYfuI6P/tiCBdvgHPGYZZ8aISokiGuKgQ1z1/oJrOXtUGPVLx0o87FD5LqgEXXU
         iGhzR3VM9K5wB6/PA/0P20Uv727rAUSED3T2ArNNXHXx/mvJbylCYHBzXQumT9oArdXR
         YqNmy39ke7JNMxiDR56iz2Ep6fF9PY5VWzzQnIi6h2fqXxoHLK4jiFWN57k5NVI79lWG
         R0cIqsbl8qcB2x71xoM+BSkjsc8GyVvU+gbBkmonJ0/1PUo0LxaUZdR0ksC3jGXYw7gU
         TXGNkdilPysNJTFX9vgbQuGHNAS73rviXAVMZ957AAF7w6iA67ygoihYDBbbi6YZWFc2
         N8/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798587598; x=1799192398;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fotnwohOeVCo3+6DIV0WXyQdD0ly7FIWYwFsFaFzGgA=;
        b=h2gSP94YroY4TiO8Omm9HmLjWqERib8OE14SABsWqWC2vF8kWrpFuOtxehr7sEjeqx
         4tCTBi1Geotxf3xLGJy7HwUxBOGVkYroRL4xISzKz6vsADcGlN5jrwrI0II89gXXhL6m
         JEsbbZC4RjYSmlcMjJWE5/wQ0Lh20b57dbbrk9bM0zw+W24NYbTxDoPEgBJcHMQqbUrq
         jWmbmuGJvE8K5/IG69bGVRuijtBlahXTb/LlC4VB4asCdEGMEn7E11Zk5P218LVCH9cg
         MZyov55YjejaUEmYZ2o5GrCHSFGsSmqOFWjvg92zeo/Kcq0jTDbapcfWPs7d+gEK6mmE
         iqIw==
X-Forwarded-Encrypted: i=1; AL+hErE+UPinefP4sHzJ+t2Fgdnqohw7JtMel+GDPjeU8jxFVeMn2akeHJVyA+OtVKa8QzBvOMvt+3w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyJsB4wTXLbkMPYpx+Ul2RNr13ts/crUFx22VU/egcBe5D6a91
	deH9rDrW9KYaRpoxnxT+/cBHFZAfGGQC0c24q64Yvh85M7xuzk7P6fIhxCxXHq2MNYpJQpBy+FV
	A0FqcVwM0SPiMqD7e8jc3OnVdiXHTvb0=
X-Gm-Gg: AZFdTZfpldCO+WK+oioj1qVxP4egndh31ylAWJu/Ifc5SQ6V/ZZ0ZGCazZBbJUB+iFC
	7VOXFz10BTquVJLOfr6BQTDJ2/UBCCBClR1ReIBobSAQvVc1kVH3g9ycTx8P6oEeF3v0qmpKCtP
	CTZP1L1IQ1EkPjcihN23t0zjv1Ha+vSCK5ojvf2i8uJloNRVADZu6P7+WJ/ecC1lsWm+gGp+8Og
	kS4TXQk78tR2Hnp0zWCyrkgY0TiFyAAwYO9sI4+bceRFIHu+qYTOoiJg/5AIDQAwXCTN8VaxYIH
	2g6ZDKJWnivjg059OSLNgTeu9g7vdwtIEGM0UoUA9BVD3ZIqeGvthjHoqdW7pYQ0Q396BhA2RL7
	y59lewulQRTstEwbUCuO0QJf1Hjftd6aZk75mNZNkrtQxNAQhJUMjUKLUTTsHuNtALokw8mmbdW
	mHsMiHCi0lNpoG48MGMZP/FncR+fUd49rAa6gB1OqFFdmVXwurmOtqxEYwv/vemiQrStq/CvwIk
	JmcBJsTQJkZsDI=
X-Received: by 2002:a17:902:ea06:b0:2f7:192a:2265 with SMTP id
 d9443c01a7336-2f77232b582mr220165425ad.45.1798587597878; Tue, 29 Dec 2026
 15:39:57 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?Nicol=C3=B2_Veronese?= <nicveronese@gmail.com>
Date: Wed, 30 Dec 2026 00:39:46 +0100
X-Gm-Features: Aa3M54ovyX-WiiWeU2uqtkrLgxkUalgctSMWePds-6ihFKYIOlHxZG_R1K8QsUo
Message-ID: <CAC8rN+BQkHogPiaqQcGFa5ZAj8_bCoqEos4ePXFbKgzhkyekrQ@mail.gmail.com>
Subject: mtk_ppe: MAP-T on MT7986 binds but returns frames to the CPU
To: lorenzo@kernel.org, nbd@nbd.name, sean.wang@mediatek.com
Cc: linux-mediatek@lists.infradead.org, Daniel Golle <daniel@makrotopia.org>, 
	netdev@vger.kernel.org, simonebortolin@hack-gpon.org, 
	Federico Cappon <dududede371@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Felix, Lorenzo, Sean,

I'm experimenting with MAP-T offload on an MT7986A (NETSYS v2, Zyxel
EX5601-T0, OpenWrt main, Linux 6.18). Translation currently runs in
software: the MAP-T rule is applied by the out-of-tree nat46 module
(OpenWrt map.sh) together with netfilter. Mainline already offloads PPPoE
through the flowtable: the PPPoE device reports its session via
DEV_PATH_PPPOE and mtk_ppe adds the encapsulation to the entry. I'd like
to see whether the same approach could work for a translating device, so
I'm writing PPE entries by hand with a debugfs injector built on the
existing mtk_foe_entry_* helpers. The goal is to find out what the
hardware can do before proposing anything upstream.

The MT7986A datasheet (BPI-R3 version, v1.15, 2022-05-29, section 1.3)
lists the PPE features as "IPv4 NAP/NAPT, IPv6 Routing and Tunnel IP
(DS-Lite, 6RD, MAPE/T)", followed by the note "PPE features mentioned
above require software porting to function." The main features table in
section 1.4 doesn't list MAP at all. So I'm not sure whether MAP-T is
supported in hardware on this revision and only needs driver work, or
whether it's not fully implemented. That's the question I'd like to
clear up before going further.

So far, MAP-E (type 9) works, including NAPT of the inner tuple. With
PPE_FLOW_CFG bit 11 set, DS-Lite (type 3) and 6RD (type 7) entries
translate instead of encapsulating, 4->6 and 6->4 respectively, with
valid checksums. However, both write the TTL/hop limit as a constant
taken from the entry instead of decrementing it per packet.
With type 3 I also saw the traffic class cleared, an IPv4 UDP checksum
of zero passed on as an IPv6 checksum of zero, and a 1501-byte IPv6
packet sent out on a 1500-byte link.

MAP-T (type 8) is the problem. With the same entry as the working type 9
one, changing only the type, the entry binds and the key matches. The
info words are:

  type 9 (works): ib1=3D64d0004f  ib2=3D00f08501
  type 8:              ib1=3D64500146 ib2=3D00f08501

But the MIB stays at zero, and every matching packet comes back to the
CPU with RX reason 0x16 (MTK_PPE_CPU_REASON_HIT_BIND_FORCE_CPU), as the
original LAN frame. The MTK tag has already been removed when the frame
reaches the driver, and there's no DSA metadata in the descriptor, so
tag_mtk reads 0x0800 as the tag and drops the frame. I tried bits 21 and
22 separately and together, with and without bit 11, GLO_CFG.SP_CMP_EN,
and different ib1.sp and destination port values. The result was the
same in every case, except that bit 21 alone causes the entry to be
ignored.

Questions:

1. Is the type 8 layout on NETSYS v2 different from type 9 beyond the
   type field, for example in ib2, the L2 block, or extra words for the
   IPv6 addresses?
2. Does a bound type 8 flow need any configuration outside the entry,
   such as a global register or a BMR/DMR table, that would stop it from
   being forced to the CPU?
3. On NETSYS v2, is per-packet hop limit decrement and traffic class copy
   possible for the DS-Lite, 6RD or MAP types, or is that only supported
   on NETSYS v3?
4. If the hardware supports MAP-T, would a new DEV_PATH_* type for a
   translating device be an acceptable way to hand the translation to
   mtk_ppe, or is there a different model you'd prefer?

I can share the injector patch and the captures if that helps.

Thanks,
Nicol=C3=B2
