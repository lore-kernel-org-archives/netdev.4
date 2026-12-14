Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284970;
	b=NGNhGSy3sEm3zsDPFZpXIyPWzvsxn++XCUkbg++zZFEDiNovnxE3cxmw+jbut96nDus9
	 xrjHxT5m+X+maJNSmPxjfV74LJmWd6+MzfPtzC2vaMkRs+cp9rnxM8c7ptMSB481996NV
	 xEq36/mSv6L2Xarug4WPYGGiKe4nkAijRt4yN6tL3cgFBuQ9eas+9dOjokn6UsZ3GsJ2F
	 PsiqCEd+jFO9NkRskEBdFieXD8d8GocMKr62JXdqii+X4TyLV7JidMKX0QryJbdhPHEcG
	 bqHSIj0AdL914YyjxIbxWPJId0Sa5sWF1aVL9MAu5QbfFfy5xzmnJyKLs1iVVNJVftg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5skhEbeO88C4UtzIfzSXd3FaAjBi3OpMIZlJH59e2Yc=;
	b=RQOvP+sXLfuaj1Z9TjxL+fHoyY8htbu7nlbCiLnjuOGVCsvIHdsc94xAgbxQIZMtWCHB
	 9T+42JLVKHqBTS+9R40iv1YmAVh0EW7VMy1JjCqZip0AdQx1B1fSrossAXow6t8y8Iqs+
	 NuVOotiZB1J9+E2t4GYgm33kOG30nmY3kOOIhfe/+zT90iYkgH+KKsbp/ZOzaOOU0l/Gc
	 zJC75JKxQjCukYpiRvAtrnixySHRN013MQWbcsPaEDtoLlP7zkXWp5U+3z0alfQGKyWxP
	 +czle/mFeUcFOFDWuVu/M0Utg88gYvrU8p8WpJlwpdLqE7isGPoZqRNFox/FnOyPKCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z9OfKwv8;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7641606A32F
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 21:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7641606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z9OfKwv8
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b608b74904so103479c88.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797284969; x=1797889769; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5skhEbeO88C4UtzIfzSXd3FaAjBi3OpMIZlJH59e2Yc=;
        b=Z9OfKwv8Vh4cA0vnO+0YASY6VHU+P7Z6SalscpDdKQdPsD/lFsFaeK6zZHp8IkwqnW
         lLPFAdRqRWFcQZHxvkKeLYeV1xPe6MSebk07X8QCuKJsjUGfUzh1T0+WBFOGyXPZlGcG
         z9rTFW08oz/1AtWT/8b9rstzkS5qZZWkEHEY7KnGsD8UvXa9mCNmxx1huQGhZjz4a/BU
         AV3UwsIflYm0OJClRcAlF7yZQbFVGWlk23CHhXhjwSu9YAjZVcF05KEN+9RdoqbyaB9t
         lzQqHn6Ae6sYOg66tJ2kh9w/MgpU1OcdDajhaEx56FzhumyA7uB/uZh0fxWDWKXxra1Q
         XPTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284969; x=1797889769;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5skhEbeO88C4UtzIfzSXd3FaAjBi3OpMIZlJH59e2Yc=;
        b=0PjE6GwKsaCNe+ch1jfoZtbHKxJkamMNF4jJFYX7/dgB02VqiX94RQsk5uRsZZPzqL
         szOPC1Kz8ZPklORxQMJ64B6NHdm7GE3pT89QDvT75uQzXeHZEd1QRVCFoj+3wPlBmYVA
         nDSmC0fNI3oXwPm+90pPqo0ts2JIufwIG5vTjTKiY7LfW+ExU9DqxBEq/XFFgYSA4C8w
         cktRmojA46FuuXBi1HJLNQCSaK8SEDFX+Dg3nKSp2VjjNyN6QHO6kL9nRceReXjvE93q
         GtKCq8VMIjvca7sc/6dIKi8GdHSB7RviHE0zLn61LvmNCollXc92nkzPdpcRPo0AmGLH
         +ULg==
X-Forwarded-Encrypted: i=1; AL+hErHDUSgmBJZH4fXLLUOx2uDpgknwreu1aOygAIUV8xTqY7em1U5Qxv5uuTpCHVSTcQzIMOad/tA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8Q1cCFK2r9S8rcMHHfyOilwMSfzuESz13UBLgCmLfeCj6/1xi
	STeRrFt3wghJuQbx7iRJgv0nBwkPPdIp079AAN8B9/2gNlQLZ9hSGSUFjQlliJncrmHeurtLMBi
	sCrpm7OqCH+Q1gxCkPOuP3JxA+qVDeg==
X-Received: from dleb18-n1.prod.google.com ([2002:a05:701b:4252:10b0:1b2:4da6:71c1])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701b:4188:10b0:1b5:9c35:13e with SMTP id a92af1059eb24-1b6252db6b8mr5349720c88.33.1797284968528;
 Mon, 14 Dec 2026 13:49:28 -0800 (PST)
Date: Mon, 14 Dec 2026 21:49:26 +0000
In-Reply-To: <72c5cb3c00c0970eb6c82f22dbaab540659bc1e8.camel@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208002704.2542659-1-samagazaryan@google.com> <72c5cb3c00c0970eb6c82f22dbaab540659bc1e8.camel@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214214926.2222005-1-samagazaryan@google.com>
Subject: Re: [PATCH v6 0/4] i3c: add i3cdev module to expose i3c dev in /dev
From: Sam Agazaryan <samagazaryan@google.com>
To: Vitor Soares <ivitro@gmail.com>
Cc: Sam Agazaryan <samagazaryan@google.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org, 
	Frank Li <Frank.Li@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>, Jonathan Cameron <jic23@kernel.org>, 
	Asutosh Pathak <asutosh.pathak@linux.intel.com>, Vitor Soares <vitor.soares@toradex.com>, 
	Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>, 
	Bart Van Assche <bvanassche@acm.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Jorge Marques <jorge.marques@analog.com>, 
	"=?UTF-8?q?Przemys=C5=82aw=20Gaj?=" <pgaj@cadence.com>, Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston <matt@codeconstruct.com.au>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, netdev@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 2026-12-13 at 23:04 +0000, Vitor Soares wrote:
> Hi Sam,
>
> Thanks for picking this up and carrying it this far.

Thanks for writing it in the first place.

> Sure, for patch 4:
>
> Signed-off-by: Vitor Soares <vitor.soares at toradex.com>

Thanks. v7 will add it to the i3ctransfer patch, together with a
Co-developed-by, since the tool is based on your i3c-tools version.

> On patch 2: v6 is a rework of what I posted in 2020 (new binding model,
> new UAPI, most of the code), and I have not reviewed this version. I
> think it should go out under your authorship (From:). Keeping my
> Co-developed-by and Signed-off-by is fine with me.

Will do. In v7 the i3cdev patch goes out under my authorship, keeping
your Co-developed-by and Signed-off-by as well as Oleksandr's.

Thanks,
Sam
