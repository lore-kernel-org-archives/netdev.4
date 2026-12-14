Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284110;
	b=UDVIn9NfQSLRuxjPwyFUfS+TDNnukL9UKBCmdjEjFCLzJuiqlR0Di3qI0hBnnGFfbFZf
	 445d1VcYQW2q58ctLtIOz4bjZi6oJ3lxbLteVIjOZ9g18snRYyHRnsWfpV3EnI/5ofXaI
	 NHkYyVXw1Q2S/qSRbni1iXF/QMosXkHdmYr+dqLoepV9e4zyFt9Kq1C4MiqIJiS+54nxA
	 l+e+EPHMQkJupCMgGGUTvY3LHwL9JHgwN9yZoM/Sr9ZbnIxhEefUsQPGnztvWqY3nKXuE
	 P8TCf/zXC3+5iHYJUm7zAS0bqNBIxdQ4Y4BgydaerGMUpCNiAvqlKJEYZPYmrlNkOQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=MKkiFmXjc7CpyRGH7SZSDkrfibAilBfCGI7I/qAom1w=;
	b=0yPTiJ02upb3FbU+9VW/u0zJQIfdLG6HplVH96lfqlTY4Lh4rsBPFn9fjYOJaWZfCtxG
	 z3/Zqh1FRQS6tWOAt7323Bku68wFXJRIGFh5p3lJOw2jnQ5dYeQ2cMFS907hdv1u7UeMj
	 iDhIeuNfMpEzNhFl9XHPqiK2yBi5BNl/8wRx0JrHXhC5Z0VrK7oEMevm+klyY2AIzXgOm
	 RGrqjhbixvz6Uee77jh4n9R16M+/JSKCXnVh+pZJQVRWANLEpYNGRhtS2+ec6YNo+7Qef
	 1HH7Q37gW3vjnOee35bH/3AXrxpQFR2WbZpK2SXwJ2hrEGmmoTYKnG3HklX6rHGMpUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lUH2u/6E";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB77A606A332
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 21:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB77A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUH2u/6E
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b03082c3d9so1176851fa.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:35:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797284108; cv=none;
        d=google.com; s=arc-20260327;
        b=NcEgteH0ycvEECQDqXTF+agaFwhUxGWWwtV+uDlCJ0LOFdhEf2KY7W8xyPJSxdw16G
         bVRRFyfOGTKcuYBSwgPxWyhspoz0Cb9cjgMEg8yG2Wo6jKNIv6uUGrRR/tucllfACiJH
         KERIdNxgGo/9KIqDOmO7vLEEoSPIuubtmf3MSIRrqv0R22DCTFDf5yzub4uzfJx4oA88
         rVzjLCWCfsw9yPA6pmh8ov8UIb7rzDSe9ri+MmjdlBAm+oy0VFEw4HJArrLX/shT2wEm
         Db+0jGG6f24rBPMfJAMhyEIn1PRmcNeD4+F5FzML0bYW/OlQyEBioVxYuAQk0wEaNmci
         JMeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=MKkiFmXjc7CpyRGH7SZSDkrfibAilBfCGI7I/qAom1w=;
        fh=oYF7u3h2dzDYkh4MSi+sc2qac0JobDOdmw5032LmXZo=;
        b=Vd97mPHkimQPB+SOacixMaLqagDf79SxldalQfg3BLfD9dRiBqjIe4xV4n1Lmgbeht
         SZScmgv3AcZu88bfcc2EJtmkQEm401HgZ7akvrcWMdM6zuk48zW4GdKGXL5WfV9PT4bw
         tQ03A5DvpdVAnKPxsDFRQ3m3D1uGASZ+PDU5Ya89l+uYCcsVDkeqXq8cn8nWcA1Ps07E
         JGs7tvlc3WesRms2UcjWnL88MXme+5yvUYMOn8lj765h8AHT7V36MtS0Zd+pWlFWblm8
         IAJJU3dcUhzDf7cPHp+Qfoy0OexcH55neOou43yG5Kw9tPPgCc0OSjz1CXmbkRtfvai4
         EeqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797284108; x=1797888908; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MKkiFmXjc7CpyRGH7SZSDkrfibAilBfCGI7I/qAom1w=;
        b=lUH2u/6EgzuyoDZEKtORzVE47SlTL7FvplZVxlrM1AwWHyD7LOncsNXro0u87z8/dS
         6YvfV+UT3FiN3KvQwP+A62KaJjWwd/UUOgyby7Hx6kOvrnQW/AMz5BC+DBF4IxU0TXsU
         pIrzIbiiIHemZgakxTru6px925A+p9uD9JwavvhQ7jW0++ceAYst7K2s9iniB7hVIwrf
         LWdvkPVx99C1LE9exHAWmwE78nbvti6x/ow2fRdBpFn+U6OAJN3Ya8yBtzL7JH5vw6yh
         fAzDvvjh+VQBhgB6Xfsg3dwfimkYGp8P4+sB35Bw66eIKqNJLJGZpw3jgaJ1Fe++EFBx
         fg9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284108; x=1797888908;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MKkiFmXjc7CpyRGH7SZSDkrfibAilBfCGI7I/qAom1w=;
        b=PG0+gApIgfSA5HN0Hl7zsNOhDd4WTP2QF4ypyIUrDxWR+ptVUvtD29nLUl63gDMT4E
         DmSzm6RAXvCgXsfDT2wFj4Mce6nrBpQaxnhUW6JJslcTSLXgzuZprTxGs+uz76y30XCX
         CNbzZ+ki+nxNm3Pbm69YKtc1Hr2pDb+sXYk1A1Ll6l7OTiLcpC3Tka7I9DJ1MB96I0q9
         YcyPqmwcjk6G2VUwEGVXEVJwWkO2XWjT33h82x1YmCJHb4xdoEm1wlKG53YqpcudIlnB
         1Nj2i9ygsjTTZ4hBSO2ahHvXlj1nEftbwaxSyKhxPW23WOm6pUZOjv/WnU5n/CxFT2Mt
         NecA==
X-Forwarded-Encrypted: i=1; AL+hErGlVMD8qvqFRQttmASuS9sI/CiYhw3l7bSVIV8TG24G91o0wrMOURaD+Bo0MAHnaUUgT8Wdr44=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRNR0OH2hw+4/3OcULsh7rBNkyVrEe4YTF+/VTptzbVHVCkSka
	dJLPY/JwspRpiYJHU2ERRaAuBCqIGPC7QzhA4WCaSn6RlUYbnON3uO/+XVKn2eCt5EAOV3tkM/D
	xZab6HqDFPjKl7/xPYJc7zSKZ9DRWxy0=
X-Gm-Gg: AZFdTZcQ3YDLrfIGtT/OjlJdvrNY3PJOVjhS6PCu7jcEIHQgo0I11/GTFeNRfwu1RBT
	E4l7jxvzhleYtfz1hVGoqTXD7Z8nJyAi+oeqnjotdcfWQcGFEQsHMSiw0c0LZZiXHOMIZ7fhhmU
	9sB2Ly+r/KDa2aRQhHnfY/kMgesbzRoc6uVXKfBmc7/SA0ibyl9T9xyWxF0ZS3JpZkMUmtKBkwE
	WcRnBkC91+cNXDlnXa/KI6mJuTkadIGYzhSuxWzCN34P4nKk6W9fbEcTr/YyF3BmnLdMaLgyKQq
	X3XmI2gbuouiGBmeP9461IdfV3FA23LjlHlQ9+XqGtI/L8UGX9SSGkVNakx5Ta3VRRDFCK3C0aQ
	xKYgLRSC7c8tCamnf73s2tOo4oOB/VtZ+hA/sR+ukPAc5XvZP5IDSuFRAQkUpm7qhq/g/mZk4MS
	OGHGpiCSIJQ/PlTstl0/Hmhf6Pf6GBZStwpnI+liY=
X-Received: by 2002:a2e:9a0d:0:b0:3b0:2b04:e3e2 with SMTP id
 38308e7fff4ca-3b871bf3c55mr1324551fa.3.1797284107722; Mon, 14 Dec 2026
 13:35:07 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 16:35:06 -0500
In-Reply-To: <179681961181.3148.6741049814710989823@kernel.org>
References: <20261206-qcom-ipa-sc8180x-qsb-v1-2-07c845ffa369@gmail.com> <179681961181.3148.6741049814710989823@kernel.org>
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
Date: Mon, 14 Dec 2026 16:35:06 -0500
X-Gm-Features: Aa3M54qJosA-HIa5wA1dHAZob5naxa602NXheHUxeKUyZE84Q2LwMbK70lZPrz8
Message-ID: <CAPcTEm8WOLc7T7ruztF_wrS5woq5kwiaCyfxWnDX+zV=4r=X=w@mail.gmail.com>
Subject: Re: [PATCH net-next 2/3] net: ipa: clean up IPA v4.1 configuration
 data style
To: netdev-bot+sashiko@kernel.org, robertijtsma@gmail.com, elder@kernel.org, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	konrad.dybcio@oss.qualcomm.com, linux-arm-msm@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 12:33:31PM +0000, netdev-bot+sashiko@kernel.org wrote:
> With the designated initializer removed, limits[2] is zero-filled. For
> HPS_DMARS, X_MAX_LIM in SRC_RSRC_GRP_23_RSRC_TYPE drops from 63 to 0, so
> the register value changes from 0x3f003f00 to 0x3f000000.
> ...
> Should this entry be kept? If the change is intended, could the commit
> message describe the change to the register value?

Dropping IPA_RSRC_GROUP_SRC_UNUSED_2 from IPA_RESOURCE_TYPE_SRC_HPS_DMARS
was intentional (suggested by Alex Elder during review of the initial
SC8180X series, as source group 2 is unused and allocates 0 packet
contexts, descriptor lists, descriptor buffers, and ACK entries), so
programming SRC_RSRC_GRP_23_RSRC_TYPE for HPS_DMARS as 0x3f000000 rather
than 0x3f003f00 is expected.

However, you are right that it should not be folded into a style-cleanup
commit. I will split it into a separate patch with an explicit commit
message in v2.
