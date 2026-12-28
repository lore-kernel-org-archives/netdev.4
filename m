Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798476704;
	b=PqoEZXDVlubIwh8pWSAZGLd/UhtD72/4OAYbf3Rpddj/ontufS/cYsD9s7uAxyz8ckiJ
	 WL0zxw68+qbovrG3e9stgg4s/6VAncXiQUOts2RnwN1rfN59LsNGADoSQE0ggj09dC5GH
	 JgGGgsf0hD/oZVIc68kwWhpFet6STvZTchw/BEvijOMq2dxygb6biLotXWXYRLJbJaikA
	 8YTZQWzhwjD0bYpSa/h6kTprptqN5dv3/Bog9TnLUJ6ICXwXSm5tsZW9NVyYHe3v9Dju5
	 r9VyBINEUgblJPgdH1dDiggtdBBW0xqi+w/mefZ7yvWP0M1qkpn8NlXCtdYdxskEMUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=qv96egcWj0Aw4zj8C+wEPmvF0Acgn9si79tE3ta76so=;
	b=nI3AKB7zbrwWkn74yg/dyLx0jglzZh4QK0nwxVrbmckA+2W+M9Y8KPyUUXsEfScVuQ4S
	 Pntz7FY5WB1noj6ZH3iN0EYscIgaMA8K6WiC2krfwqN3btZtKNGd57phLfeiRyNjEUFPS
	 G6oxd+XniyCkzjwR13JVZy94ujKc/3Hej6f+351N8lNqStKLgQ4/SSMwipU6I1GZPdwrn
	 Oo/l0Bj49EAEjVCcV375cALouy6+dNzd1Tw5n7++krSU+uelmLcZuVPVLWrdjbTG+EMgt
	 sNTHQds6TKOtdWKp3r1cD4U2QW29u0URSNh0e1FQGCZRxr21vrIA6+C9dcynDVZos9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=mdUAeO8x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF529606A682
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 16:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF529606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=mdUAeO8x
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFmIcE1784956
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 08:51:42 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=qv96egcWj0A
	w4zj8C+wEPmvF0Acgn9si79tE3ta76so=; b=mdUAeO8xbigCJQMipoCwicFFbQz
	0zAjyevpATsDCctTcXI1mWVLAjr2L96/PAQXJIuXFenOk4wVJsAStvMPoEqJLmrF
	tITMVnuaCqXjLoHIVWTk73BfjKUNh0YWhswtPr4mhfWD2I7s5zMYqNiHwz4XqOAj
	ftXGiq+CMaWA91BpSfdyeqNMmtIJqeBfA3O3OUY+TQOScWrY+vHerPnOxHGuZqsY
	Pa+uhDTn6e4pYr9Mhf4kmjQZEnH4vWO3BqQzb06hC8xJEbGzdE4/cvXOVvyAMkJt
	8Vsw4jZCDL7KMLdTdDelyT3QCZmjHowOAcsuD2shWr076zPrnLH2OxIy/8g==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ju01p5qe7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 08:51:42 -0800 (PST)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57e3f40cc16so3509020b6e.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 08:51:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798476702; cv=none;
        d=google.com; s=arc-20260327;
        b=dZfd92ur44j/LBo2Ba8NCpt9ENWSvHkfUhfMHXJLLxuDBf5cI59G5qzMouYEQtc0xF
         LQ2LQ2ACgjf1jQAs624y5mjdGoiwQSfHHctKF/j78EBV3yo2hjXekW6hwLNPbSFHJB1X
         eGqByK7H5JvJHyFOyapN8+yG9pPgbMST+E5zkG05DLFo6O1yuRhha7D0i9fHnIcVaBfv
         RnHMqSUUW/GRDEEZDMoV43c01pOYFJCNfVEADTBlLKsPRrcv65MXjdToDvLOw+sIJaec
         mZtjQ3yeqVAfYM4ew5ifAOym+MuA3UQqkLMI/lkrrREC+U7U7/bMxOShq/gTPlyr0Fis
         sZnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=qv96egcWj0Aw4zj8C+wEPmvF0Acgn9si79tE3ta76so=;
        fh=FDHtfpypMCpFuVdrFn5hEfIS2FiFledTAEQb5K6Yd+c=;
        b=YQHf7PXEML91nIeiIvKUDjkEUFDBOVbjOTHHifgR33nOixFzO2n1pzEz3qKGol8Dw/
         +pmFGGe174V+eA26XpKsSQJE2N2HQSvq/2qjpe8NkU752xa+QRDC06PUAfk0xbzSQ3Dy
         RPvsteCfLndGLpKtlxAhNNqmlN2dVBA3tV2vt7LJGGGHWCBmZxMe4aAPUFHD7D15FeqY
         PZJnt0m4BoMXkL6Aum/D4dBkPWUwQifwq88OF9+77G/6WM+oI/VPf92+jjoD0Tdp9WID
         hATCR/6IpYbPV47z8xtJLUg+m0xegBeoe+xLsjUWKu5t84qRBjFFBdalLbTNSXaTiiip
         DL6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476702; x=1799081502;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qv96egcWj0Aw4zj8C+wEPmvF0Acgn9si79tE3ta76so=;
        b=vKpe50mPsiK0Ict4Jdmn2RqEHP4JSKBGwdreP1as+YfvTTQV4COYjWShrnUFDJxigz
         ESP3Jr33xxBlsu1d8gRQvRiWC2gmOfd9q6zIMVVYFnXTGXoIwvIupKBIbyNSBzTAPIC/
         YtS2ZImYu7WqL9w00SIpnm3qg9TS5u87rkkP/ieiT6qcGZqfk9bAlGP0NMkFUgpXMDrN
         jCP8XPEyGBufFPDym3IJqc9n9un1dN2uSOXR0i/yLGyY+NdSh4xMLBHY9WnSpAnQWYyc
         Pxd8qsD1jThAY1RKZM7lldnCnwNfEvMxvsS8z0X3+89darE7iSdT2qZjnsGUhXXzQU+o
         tESw==
X-Forwarded-Encrypted: i=1; AL+hErGOL3siA+1rdiIFS6GWq+rUriv74Zhc4ERH4LsxJJERwC8CYogm53JuKWUsvAGgxxIgNfuTwfU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGa1qJxUpnuRY3y69WYJyk/DR0w6X80BHRR2TOGfLX6Y3nkiK8s
	0MJFo3aLYeCLjOi10+TLX+63LOUpxtsRJNFeuvzRnjClU1lHPDzalVl/NTvvd1D1RIisgWSf2j7
	BAWIoc0qRfqiNfhOnNVIKLkweyBYT1BUmiceBHjDEW3QT0nkFK5wETYl/xNnmplrnQaP7nOr2cZ
	Ezji5Uj7+FCyensjTMEXHQQGZyNK21TwA=
X-Gm-Gg: AZFdTZfhI40fr3gEygxOYEKxqRH2b2xC1Wct947B1fe6bfHalJ5a5lfE+/TAFh3VK2C
	cw3vSiMrc0tz0y2LDiYoJjHl2FphxLQijyT7oxvrb3rSrxw4KXvjCAUdu7oExfSql2m/h7PJQvC
	7Utp6ai+eAaf00bD7Y2im94HCg+nu97OppDP1NxaKD1LHT9kYxiOy44k2U2/gmSiMJOw==
X-Received: by 2002:a05:6808:bce:b0:4e5:2f2e:45b4 with SMTP id 5614622812f47-5899d8b0da1mr14897635b6e.21.1798476701984;
        Mon, 28 Dec 2026 08:51:41 -0800 (PST)
X-Received: by 2002:a05:6808:bce:b0:4e5:2f2e:45b4 with SMTP id
 5614622812f47-5899d8b0da1mr14897602b6e.21.1798476701533; Mon, 28 Dec 2026
 08:51:41 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227035219.91079-1-danishkhateeb03@gmail.com>
In-Reply-To: <20261227035219.91079-1-danishkhateeb03@gmail.com>
From: Alexander Duyck <alexanderduyck@meta.com>
Date: Mon, 28 Dec 2026 08:51:29 -0800
X-Gm-Features: Aa3M54pTd-AXPby1RVoIFj0emBmB8Km1CMAbo3oeL7lBNnd4qL9nLYSK9CYSZgk
Message-ID: <CAOqJK27NQgtqEBTMQ2VXrhQbvSd81vt3GonJU-t8wNMY-qyJGA@mail.gmail.com>
Subject: Re: [PATCH net v3] udp: gso: Fix checksums of tunneled GSO_PARTIAL packets
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Willem de Bruijn <willemb@google.com>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>, Gal Pressman <gal@nvidia.com>,
        Alice Mikityanska <alice.kernel@fastmail.im>,
        Alexander Duyck <alexanderduyck@fb.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Tony Nguyen <anthony.l.nguyen@intel.com>, Phan Son <sonunix@gmail.com>,
        kernel-team@meta.com, netdev@vger.kernel.org,
        intel-wired-lan@lists.osuosl.org, regressions@lists.linux.dev,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA2NSBTYWx0ZWRfXyKDaw33mE06u
 spizD2XBtHqjo4GnxWM6f4P/t27kJmULkAUApZVUhajpNsP57WyU3msCqgMctG4xAlGPOfJpaA5
 c7mozInHdLH49RqZ0C+pL4WxQWRArPE=
X-Proofpoint-ORIG-GUID: 97ZajuW-18CFiIM4LxiFOKLjykKv2-c4
X-Authority-Analysis: v=2.4 cv=UPZIjyfy c=1 sm=1 tr=0 ts=6b32939e cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=jCddH8ec0KUNCymVuxII:22
 a=FOH2dFAWAAAA:8 a=ZdOJq5TVHUfLlYI95PwA:9 a=QEXdDO2ut3YA:10
 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-GUID: 97ZajuW-18CFiIM4LxiFOKLjykKv2-c4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA2NSBTYWx0ZWRfXwML46drrtZtu
 mUfbn5qzpRhNgXU2RL3BfrEq5xgnaJD8aYn07mAui7wHp5zY2KrmkWc6LF9ZoTM5PweNHB/qCN8
 3GaGD2wDDhuRbUEyJicoytwkRlva8lSvA4IUv45fXLiqkOWLgePDjZ8RDkyxZD2dp3w6+PgRJHW
 Hvxqu+Sl4GhF1NxktyB3Vo0Cz8VmBI7Kd17DNuAevMQqe6JoDeRn/ODnsXhlixn1bQhEIjpwUJK
 pv3Esugm62cBUmIqNZ2f4sOwVedKjqmgHALzhoss1YiX87cJUBqbOCe51aWPdW0BvWw4IksLkla
 TmJMAUjj6f3/9/zi1PHWmk+jhEnd5wxnYJahveRhlD0MU91JtsRcOgkrX2YLSIZUNJq2l0WqWzm
 vdt0YYeel7bqBitKzSkwgfWnNQYaPhSz2fuQYErx4uLlkYp/1YGRPPMUnkc/EoS1s9uEOM5HlrW
 BlVIrQTp+TIIle47W9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01

On Sun, Dec 27, 2026 at 09:22 +0530, Danish Khateeb wrote:
> Only GSO_PARTIAL needs uh->len to be one segment, so go back to the full
> length for other GSO skbs. mpnic relies on the changed checksum, so
> adjust it too.

The mpnic change matches what the device expects. Its segmentation
engine wants the L4 checksum seeded without the length, as for TCP,
and with this patch the seed covers the whole skb, so the driver has
to take out the whole L4 length. fbnic already does that for UDP, so
it needs no change. It is the driver that currently sends the bad
inner checksum.

I ran this in QEMU, with the mpnic and fbnic device models, on
mainline a79543c10b20 with and without the patch, and checked the
checksums in a capture of the NIC wire. The traffic was UDP GSO with
inner IPv6 over VXLAN with and without the outer checksum, over
GENEVE (mpnic only), and without a tunnel.

- mpnic: every inner and outer checksum is correct with and without
  the patch, since the driver and the stack change together.
- fbnic: without the patch every full-size inner segment has a bad
  checksum and only the short last segment is good. With the patch
  all of them are good.

> - csum_replace_by_diff(&udph->check, (__force __wsum)udph->len);
> + csum_replace_by_diff(&udph->check, (__force __wsum)payload_len);

On the Sashiko point about padding: it can happen, but only for a GSO
skb shorter than 60 bytes that never went through
mpnic_features_check(), such as the last skb from a frag_list split.
mpnic_xmit_frame_ring() pads it, and the device then sends the
padding as payload, so that skb is already wrong before this patch.
That is a separate driver problem, and fbnic has it too. We will fix
it in both drivers separately, so it should not hold this patch up.

For the mpnic and fbnic parts:

Reviewed-by: Alexander Duyck <alexanderduyck@fb.com>
