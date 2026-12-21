Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896745;
	b=ROs0WNl/SYbt5LcNGEjoIWoxX2O843dq2d9TN8BzgnMreZ5gR8SNE/OJhU5bsJ5tJeAm
	 iJSf+AOaqgLdwX6dTw+FG/DzfWkE4sjNDPASewPROegwPCjKzZAhMQU4KI5DzFYVKo2mH
	 iDJe+qtabcKQEq9nhgqtDpNkUbnVABx1JUUvHpGVQulR4lwLo01AhM9uQVlg/TRCQ3T0w
	 iDpRoka+Lji7dH2P8sUR2Cy8B8z/qqtVz8EGVVi934IuVSEQuD387Wpr9AA/Wzpvp+CoZ
	 RjFzLCoICjkbb5eaRFgWvpQ8yTvCe8UnmjjgvmVqYrkIyoQAvG/CkIcJaqobrt12Mjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jXrz1A7yqQ1AevBOgjfRgBM4OX7VCbmJpzsd5ij0hUI=;
	b=CySYZDp6Zv28AWcahUfZMDwSOU8tUBHKwVhGZ6mOd+JsjlckoxoxZrQ+eCnp2OhspdAu
	 YLG6ZHju/9a81oZdSa/nGIlrDCbL4yDfTMdzSta8Y4ypmsGzZ9g3jNscnML2OoofYVOkz
	 pr/SBnjVPfeYG2U7tYoTdKLJPydDgc/E7c3Oi17Q7qcETVFZ3Sf/TvlwgR15SuZkJuTSK
	 NDWfWS4IC8mpp+8bNU/w+66L0hS04ZymR5brbBudPKUb7gz7vDPeLDWsrpSZ5G8i8CvNW
	 WANtwpVZgK2Avvo/M+vHgzL4V9ebMK0e6R3RpUyopIzwtR7s5Od7OGNpjNdRspPjXAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ymXM4TIl;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA50606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 23:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ymXM4TIl
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-6b1afdf5196so124888eaf.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 15:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797896743; x=1798501543; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jXrz1A7yqQ1AevBOgjfRgBM4OX7VCbmJpzsd5ij0hUI=;
        b=ymXM4TIlVboNz4oHTXrlSJJ2sjT1PgarqUFgJN70XF16f/gXpXPtctiRE00wCDOxlh
         /GN5H+ESca6xILmeHiA48NvrhdJaxujepzRdIYGuM2JPevj7savDlqtzFlWnR9w6mJgV
         Z1mPXPRzkvYAjT0tG4k+6E0otAmMh1BPKjScghV8RG3XIoW5+HGbpDlfzZvN/96vBsqK
         GEZrzAasyMi8HFM+jE5fSus3TzHRXP+WrCbuhdfQGxEEUUbuBF3/U3nuGSEx5eaaOfj8
         XKhOJul5Pc0W4cZAjJuUwDDtA2o0gbdx0kQzSvWx2LvZKNBXJPcWyExkTB3AJ5GwB/UC
         maQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797896743; x=1798501543;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jXrz1A7yqQ1AevBOgjfRgBM4OX7VCbmJpzsd5ij0hUI=;
        b=yss5zFF8K2/ck1NAA1x1kAidCGu64VGKcD2QmtjYgLk1mxhkNIR/qodK4WRedGQEuW
         IKA7iuqZHQtyNl7wxJYF7EdIm0m+7Ku+Q2nUVju75exW1uN/L9niVRZB3GKNWcLtIxtA
         MyImO12V+WyZaFdSjMpWefBUVTq+zAaNwtKY/88W7AVz644ftQqxseZQAWRHGYa04Ifl
         a4nOxXill+uHVWDjmSwzmPM4Bi4GTl6eTXA+7wvn1+U/BH8Qz9zAfsSQqiO/ms+v9J0P
         y84ekPCtyClbv3KCfJxPurSUisnxl1yTiaaDZ4tpmXOFrGL2De+UTAwoIy5FBYs65e81
         leEw==
X-Forwarded-Encrypted: i=1; AL+hErEUGBDQiERDXun928XsLv+SE0vWtTSejP1V0a+HqucW9XEodY11qwSSqoIiGCrpUW+WEK/GRH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFc880gzI16fNj14Be7MQz8xJJagoYc8CAr7QsNca0MCoXaf8uS
	wPElkRssx3+1cx/ph79GQBtophLHolOecOq4D1If5xT7KzcC5hP5mkil
X-Gm-Gg: AZFdTZfy+VIZXdYoaNDhBcAnMuLiSOhPE4+Em2UnMdpJz+BPmNwmSShjE2MSfju579Z
	i6yD4x8vuPJ8gtu/6zIiqQIUpKoeQ1Xff/GBDRqigF8jc7fSq6HU5ldYJxg1vgK8byX1wQ2quaF
	BFHCFh88s1G3B3Osu0NEuYXxxk7qrwsS01YP7zqSYNlaqyhiPYH6DoQ2ASJVIMqJY1Z5FR2wxVv
	mPuc/d9XkbG3V6/Ad0r+StOndvqcywsswEF8v0xb4+gc+67PCbI8xGaFdRC4+EbsG0bLK6yd/lQ
	wxR/Fm/RRz7y8NYxTY5U8AMvWrJQoNPL0cFDjMK0cu71Z42zE1t0dSH7Lwer9fwpL7r8ip2HN1X
	D0Jxm9RlywBjNfa4p0KS+bKRwdgGuzL8949sNvkbeLCmX8hOVBTqiDfSxC/EZQMP5Cr7oZuknyp
	GL0d6EkNZPAE0yBEVZ3odF34DmeokmrK6pVUErE3mMzxd/gPxxyhALv2/hHBGPF0nzt8vwGl2Pp
	bTZioEyibXq4g+Mc9eQ0aPQTCW3RqTHdKlBohTSqcn4SRLL6yFqrX/uhdkNc/nOT4cYIg1hKQAC
	mxNPBUiWyZhqBlSX8sdxyh9OQvdZuSRAsILndbx6HkHbsRjQYVOvjqJw3Vs/Sx9ed5gpsUxUC/T
	gXOA8sMoRSNKIrvuys9j1OmqyDrJbilLxi4U/GEE=
X-Received: by 2002:a05:6820:4b86:b0:71b:8696:f9ac with SMTP id 006d021491bc7-73abd13cac9mr296406eaf.1.1797896743604;
        Mon, 21 Dec 2026 15:45:43 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm3974482eaf.8.2026.12.21.15.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:45:43 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Ratheesh Kannoth <rkannoth@marvell.com>
Cc: Sunil Goutham <sgoutham@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Naveen Mamindlapalli <naveenm@marvell.com>,
	Hariprasad Kelam <hkelam@marvell.com>,
	Tomasz Duszynski <tduszynski@marvell.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] octeontx2-pf: Fix unlock of unheld mbox lock in VF VLAN setting
Date: Mon, 21 Dec 2026 23:45:33 +0000
Message-ID: <20261221234533.1011836-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayiwSFBz30UUugve@rkannoth-OptiPlex-7090>
References: <20261220170006.3834318-1-bailuyao1997@gmail.com> <ayiwSFBz30UUugve@rkannoth-OptiPlex-7090>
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
Content-Transfer-Encoding: 8bit

On Mon, Dec 21, 2026 at 10:21:20AM +0530, Ratheesh Kannoth wrote:
> >  	if (!vlan && !config->vlan)
> > -		goto out;
> > +		return 0;
> Isn't an error case ?
> i agree, this is not introduced by this patch. May be we can address
> that in followup patch.

I think 0 is the right result here. vlan 0 is the request to remove the
VF's VLAN, and in this branch config->vlan is 0, i.e. the PF has no
VLAN configured for the VF, so there is nothing to do. "ip link set
<pf> vf <n> vlan 0" on a VF without a VLAN then succeeds, as it does
with other drivers: i40e, for example, treats it as a duplicate request
("duplicate request, so just return success"), and ice returns 0 for it
as well.

The patch does not change the result of this branch: err was 0 at the
old "goto out", so the function already returned 0 there.

> Acked-by: Ratheesh Kannoth <rkannoth@marvell.com>

Thanks for the review.

Luyao
