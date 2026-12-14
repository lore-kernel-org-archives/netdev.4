Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284107;
	b=Yh/4VV4Uepwjo8royZsQEewqrXRm2p4bQcxI0MCCeY2ICQ4xsqyrPZXsnIAIydxWYbxS
	 s5pjSOEslm4bJMYGXbNQpljPXR5eQu/QDOr3NL/o6YCxeVoLdJpZjURRxTL+R7QrkoyxP
	 vrzEV1PTdyzjI5lo9KfKO823cOYgmwSL845R9nOz1VDlpyWSzdBBKa3KqaoqWS/INKbPP
	 PwXfTAchIaukDosWGcNxFJcA36EutRlUpfYTICm367Od01e4tiKPbjjZwW5WnCKEmew4a
	 dkgGyEHoYCnzME1bOBeFE9rN2V/N7ajxJHKUVWUOK3Y92ohqoOcgWvg6Ve0Gm9AepkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=OKM56Kk3pXX+QDeh/YRmn1LxoNh86pVro0rzPztgpcE=;
	b=Ke9JpObCF11RWBLUqAzVFxxvdDMnaaN1Zz9n/EhIag0vcnFsYh/9YTeXeRMGnwe8tjJ9
	 j1JlGAJ/wicnfxQzSiLmv/iNK1h5W3x3r1LuAfWSRIVQmm+XE/C0m+Exdk54mHVLqYj+f
	 mefobbMKk4i8tSYlgfh5ylP2uEaRLMPxnvnIA7NuoaPL2KT8Tvjk018ZonhqR7yhDGdzF
	 hJeBeeGxnDqKgY1XaMt6vp1yBdSrfUykSVDx/Vy4ClHfWpe6G04s05BZ2iNM7fu8gU/xV
	 cTNwMwKqYq8M7YhnpLy67iq1A4x2y5XodbvKQcQhckB0CAH4OuqmKEkMd/5K7mGOBjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IkTc7C6g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C1C606A334
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 21:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C1C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IkTc7C6g
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so5486860e87.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:35:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797284105; cv=none;
        d=google.com; s=arc-20260327;
        b=JU8dSRo0+iYN/zU3D8EuInaqutrb9/9mc/XxRH6gfmYu3Jm0VMc7+0ULNY2OB2NEMJ
         37a1zO71pHjVEWlJcrb+gD+9V3ZVq5KJ5Ngx/3HgF/pNbf7r9onodNkV03ZHy8lAXEZW
         fmHtUTd5K31uodNDSf87mTfnxtgGunEbiDyJTs086syoZORO2b4kXV0OXCdcOUlIVB2t
         qaY6Mg/KhMhN/wB4U8i/1NiF4/kbKZICIp0pIzWgiaqRT4DJylYQu/LANWG3sVwV9FQD
         Tm+BL7mAddwC8/hJLfriFMB+eIP/5DHmwRFNiHOSnMgE3+Wslj3YTeE5Za9dX9ZSDGOy
         XD1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=OKM56Kk3pXX+QDeh/YRmn1LxoNh86pVro0rzPztgpcE=;
        fh=G0VQWWaZYXIc1EhOk5D7ouAz378TglEtIpiTrZmWSl4=;
        b=eHHem7gehUSbSWLquVNncRmb3klbK9ZbLoXMh2zKHs8yvXzm9nFE2hEDGlMY04oiYr
         WI07mTaiPtEuApCO37HbRZ2C54/9/AJNVXeybULyXWgOizjelrRRwtUSYEiN2SnTmT1A
         6bo7MKk6yCCji+pqMsfZgN7n6GshTl2MqeP4w5nKzVLencQ4xISsrvTxqKMi6GWclqzy
         sCg7ImbJXsOYfiDSWUvXliqs6QD0+GK4P85CraPKczt/7rGPih2oouB4MIH8qdHkvMCM
         RusjWfN1e3jkqZNaEa+NVEFAb8wjVz0h4gXDK1Xmv2FfOyl14rQxuFhTbvfS1qgF9d04
         7Ekg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797284105; x=1797888905; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OKM56Kk3pXX+QDeh/YRmn1LxoNh86pVro0rzPztgpcE=;
        b=IkTc7C6gMWor/Mac224bqRBRArHAhwRyESIacanR0dYXG8GyVf1zqJT0yOBiydQIO+
         w3EMx+hpfnPw047sqpzOnHjAYrYUbv3arkavhgFH9dPQiadhalpbXbYsARPvmBIxO6Ki
         Hw3j3Mtn9zcuLqc9VgvcuX+gV4NFBKRBWZv4cEmaa4CUxbhDr7g9/a9oBkIphc176/2D
         gHCPwC/LXvrQrhukMQauOG0B7fAAsip9E6wjhaU8gW9AgjfiaSksN1x1l3oL9/zfhMSe
         OYXPfrr4kCzGU7ZknKF/QIg3BLlnJfhHwICdSM7+hrJ+Pcgh1xd3j5dkWs3RPng0BVHw
         +NpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284105; x=1797888905;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OKM56Kk3pXX+QDeh/YRmn1LxoNh86pVro0rzPztgpcE=;
        b=BnKDCUBGPHPLJnfsMJSBerGsGHga8DpWrUJeWn76oLS2QFHGV77c/ul9zNPH4SKyTN
         xntzzcAWfYQPH94ZYxuLmxWH+VLXdP7ECkKTlFCJv6GLChJAMnSso8ZnoHjQJf3pyAoB
         4HuyBCZBLn9A7XvdhJAevP70QC9h5sBA2YAaQX65VW8vt3jl/F+eCmaSrzLcRuN4Y+ub
         nxG5p56hBdBRkKq0d0M8POP0Gq990NBN1t2YpaH+JQLg6A2NuiwVNY3sp/S/rstAHJpz
         dcVXp6ctQNhzM5mjVuDoGITccK2HJuIm4IhJ/bDMsnX5rYCsj1cB4h+d1dxe2CpokOAe
         Yurw==
X-Forwarded-Encrypted: i=1; AL+hErE0n8Lk0+f3snGsSX7KYfxMF35vWKk1WwhZxEOhgtvpFoVCYUcExqQvzMh/iSL8pdcey8FEB/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFa3XYWyj+PamdezaUDsqInyFK9M9sFwjtZf1GpPTK8qNPqcAGV
	pJIMlyPUD+vVbDvZ7tZNoJ4DdkaYB+v4oA9ER6MHY7nTI0APHbkyDeYJ5p6kpZEj9dfGP6L0WO9
	o4lXqZqNqY4Z2Ksf2P3z0mwz9POoYecA=
X-Gm-Gg: AZFdTZeeRG5cEJSrX+w5M+Q1dzdhoK/7JWMTB4y5Q91X95g1VZwZhpNX5RA12RoCidx
	Xu8qtYyl7wr0hkpOAZ4leegDlcpKVLEUr0Gcxy6rlGK9E/XSj+ANjuI1vGu8KKremcevfDhs6QJ
	Z6stGT12ybb0uTrhu71eJzvd4UT9LOfjBJqNsMLrN6t+e/QKG0Hu9A+Eg+AHZlXjVvxHZPn1zJH
	6gp67xoyIq4r0VRX3ZM/8eM7WeolRcJ/KUSk2LTvVimFwwe95JKE5508Cjbx7vaekaPF8dsG7tP
	1LLrCaCfQnv34P2+nZlKrNogJOYKkG5Ucqrk51P5N9rLa+pL22FIhXYDtkA9tUzbLyp3G1mBqo+
	MOXvMxWYtQklj9UMEbmOiHes3kQOTIKRVFkRKOZsIhPANPhk4qmoLkQAmlZ8XFm3+b4b3VzTSQi
	UTOodZ4Vux7tcDg+vY2CBmiu2Lx8YC76t+R/rZ/Q==
X-Received: by 2002:a05:6512:10c2:b0:5bf:a89f:d46a with SMTP id
 2adb3069b0e04-5c518360518mr1870446e87.7.1797284105305; Mon, 14 Dec 2026
 13:35:05 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 13:35:04 -0800
In-Reply-To: <179681961046.3148.11333336067239410138@kernel.org>
References: <20261206-qcom-ipa-sc8180x-qsb-v1-1-07c845ffa369@gmail.com> <179681961046.3148.11333336067239410138@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 13:35:04 -0800
X-Gm-Features: Aa3M54rxtLF_O_Q1QmXr_YGBfpSIWL5PwiKDtVzAcEC3y7QT_LIlreFIKGFecoQ
Message-ID: <CAPcTEm-kaHo+5pd3Qjacjoe7AfNJqHh7pHhj1rJ-Q61RJF4vVg@mail.gmail.com>
Subject: Re: [PATCH net-next 1/3] net: ipa: set DDR max_reads_beats to 120 for
 IPA v4.1
To: netdev-bot+sashiko@kernel.org, robertijtsma@gmail.com, elder@kernel.org, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	konrad.dybcio@oss.qualcomm.com, linux-arm-msm@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 12:33:30PM +0000, netdev-bot+sashiko@kernel.org wrote:
> In ipa_hardware_config_qsb() in drivers/net/ipa/ipa_main.c, the QMB 0
> fields are encoded into val first. The qsb_count > 1 branch then
> overwrites val with a plain assignment:
> ...
> To fix what the commit message describes, does that assignment in
> ipa_main.c also need to change to |=?

Good catch. In ipa_hardware_config_qsb(), commit 62b9c009a862 ("net: ipa:
define some more IPA register fields") replaced '|=' with '=' when
encoding GEN_QMB_1_MAX_READS, overwriting both GEN_QMB_0_MAX_READS and
GEN_QMB_0_MAX_READS_BEATS to 0 whenever data->qsb_count > 1.

I will send a v2 that fixes ipa_hardware_config_qsb() first and splits
the intentional IPA_RSRC_GROUP_SRC_UNUSED_2 HPS_DMARS change out of
patch 2/3 into its own commit.

pw-bot: cr
