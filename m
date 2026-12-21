Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797846153;
	b=KoQPRzWlMecRxJIWQAn+0AaKKYOr2K7LSPU/5iYN5zb+GciA4wt7Dh0r7CTrh9wGdw9A
	 EpKHfe5jLPYtKL5FJUF9h526zkYaj9+2Sk/OQv5PPsuDh1AJVIj/2VUtqo2b4dNjMI2EG
	 JMZ4xMR3nR2SBGVt1iyUSksPfuUWG2PHAyKAhsp7s16ehfIRu1GXB6h8VLRKvBM8XC6nr
	 dywssVRS/+qwjrPd2b4wyYQz4kO2yiPwPlX+mUyaPH50Ff4r3eLGHXod/2aWlLvtKaEyE
	 CPKK/ScIOM6B/KzDdBDgRXKjaa+4JYwSHIHYLtiY7/PfS04eqRt7geQDNXXXVOhs4tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=nbGYsOiYJDq5YvdPP5+2v4GsU6BQZ4jxu2rrvgxeMBU=;
	b=a83PwXcc0ZxrUxEZnvVAS4t8H4cGsV5dq+5lCL8W9hpMzwfSrq6NjM/1ec/Yi3qe8xSv
	 oPCNN4LKC0o1tRklekWoeTWyaaOY/omaLRNAEbnanInSjR8raz2IV91RHpG5YE6ets1t2
	 i+UJImFnTKyEI2TkX3Oj296IYVoD2SGru+wVVEb5YPvalDZT8+MEZ0J18x9X3+8WPjjqD
	 SRbrQuk1uQjffX0CI1CBX3nYLKEhK7i/rer15Yjn0TvCRoFY6n3jnpNbvJX2zZvAjlD/i
	 O6/5yoWIiSqW5mkCXGFf45UoBkS7OZUJ/z4UscbSnSLVRkWjL1P2H0GepwpjMU/q2Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UdVd5fjg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3720E606A332
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 09:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3720E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UdVd5fjg
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94caa6bc4d1so571031785a.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 01:42:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797846152; cv=none;
        d=google.com; s=arc-20260327;
        b=To0eT+MkS1oM8jlnPeDRCOLigvRGG58FHzDI0ONTGc77KSjymr+rbJDuxtnzI6nFWH
         0Fq59wSfvS8oQrL/PNs6GQlvAGoL/a1jutOTFWhEQah6/Ntj332gCC9gTylOvwz+tbww
         qO9arhYxWxReykXMCYhhDqzX6Uas3KT6gTzxlqVw6ztPY3SFNS1Ea8ooPTty7zGZR64m
         UFSi7fU3FdhenwfuMaZZ+2Zma2LyE+MULZb27FnvODL3JnAXDOnmnxyjKUwsscPpHblZ
         o/QE6nLdkIcp2ZMhiZfhvCEljrrorUGdf0Xf6+siqb9t1dYoVwjncZw1+ndoZ4Ym8vGM
         WdUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=nbGYsOiYJDq5YvdPP5+2v4GsU6BQZ4jxu2rrvgxeMBU=;
        fh=dnAYn6mWYuyVxyuAkRQXelVPWepSZrukGcagNNJwrwE=;
        b=MxoNgiS+JveMK4f7kZzJTPcLfdj9tBe83e6O9wAeU7PLVQmeVbrbSnt603U5jWBJhl
         sGJmZnL+VYytmjTGL0qPetMmNsejKUHqcWqHmnhYx/LHtlR5Qawq1q2Kc48UC+dLvf2g
         xZAr53orXHESEDBlyuRwkDvIzylx1/juBEXoGzuRFqSTfZbACa+35E+eFWwfM5BXJ5Wr
         n9UC9e5MZDRLmTtcYUqYQuDBLk0Hpyk3xn6irKU5AzicomI91PDLDKyI5psxJ2XavLDz
         cQS1m32uEfg8XRHgdMBT+0WIeZ8UE1Atp15dlWrs/bujrEPoS9W70DCimEKmXfmt3ELi
         nyQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846152; x=1798450952; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nbGYsOiYJDq5YvdPP5+2v4GsU6BQZ4jxu2rrvgxeMBU=;
        b=UdVd5fjgOnBckwWkcQysW7EOark3yrtLQq0+E3kvgs9h9p+oElJnchvWrMzC4y/ibo
         oug0axfaZuHXp/H9jff0WcUOgeMYVa4xhGey5FZzeK4hxpJzapzRLYPrt/aWFJTwDxHG
         1GNDXg/4i7uEm6wRENF1WL7Eu8hUmRVfqXuIwf6Qvmt4WfAlZQEvwhRrmOjbO+VZ/Wtx
         IthW5Dcl3glrShhTlIzZs7e79AHMdFLeoAQ4tNCl5eZOogtjEKq40SdcGLeeZrUkkPgQ
         LHR+a7qrw4b9d/41wcjCslWlNUAci/lMnozkTYVYytpHKjcju1Kf+Q3Yj5h5daOOuec2
         GXbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846152; x=1798450952;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nbGYsOiYJDq5YvdPP5+2v4GsU6BQZ4jxu2rrvgxeMBU=;
        b=kiJIz+YYxb+K4CPAYKsOkhCfL3RBQnmjkivWvCKbdKN/HZRHaMEySNBj1pew88IPsp
         qlhhZjIAO3gTiLf4hAtgO9Y3AyfECrkpyzC2K0JOMZwNGdDI6ui5OHM7iN9u14KXxH3K
         0iacHz46hQZbEnVC3JvWaCTlvlwON2j8RX2g3WW+11FOvUH1Lcu1qkwaeCVR288SrZ7n
         Gqxl0d3nHZADkNafAp5rPbRXc7qO9fs8NsZajfYGjschXgiWYklomvlKiiE4paOXr3hi
         UWj1iJcX+50vDK+J3rv2vZO6RP0hTDec7mOISB7TpJVx3MGOajmxHsjphurZNzbb3IhB
         Pi8g==
X-Gm-Message-State: AB4q+uFalkKGySiHgJHEyRtfLeYEqYa/RoJsp3wXgHT1fcPH/P5RX+na
	cgCegnouCInQQJ4AvGnlVySWXXJGXeDlvrlWoTtlBu/bj+xCuQ5DYkYCT85QFW7Cx4Y+S42uG5g
	joDrmxdHNnWd5GBhJfV1IK33EYG8bUlf2dlsX4cOKrPUn
X-Gm-Gg: AZFdTZetL/IGDoY3wcCwirvGzn5EEcvi1xreVK35qjZ7n0yBNQrdhYKnE8PecP/3kpi
	QsbJ0njvDUR1n/3QN+6eL4fR0ZU2Pc8n8FgrX2DeZyj2ht4axYf7PZBm731dohUO+ZcYE9t8liW
	9eqLKt9Jj/YQeuu0mpWN9fs5Hak3zsbhmqCBBZ0xfKn1jYShp6BRKxIKzKhPOMVXxQcPnFDpBDc
	s38MVYliy9ivQhaKPDhlKYEs133Ils/ZrgyHrekc1VVBCxGa2+YIB3iYzJIuFfVYr8ZIVZx25tD
	zPQe9/+eiQQemYGBJPCm2LRhubKT/UvuJJkOK+TkkjhebBtQt69mj7nHCGEZUAC6kuoZS6OP4BC
	FUI3WpFpvBS9M8NNDYVWkbVOaPMHNghtagFmmWxeSUt4YFVRKSjzky+yOd//sCPlvqinUKpFNlI
	flVaQq9Cdf1cPISv6pvBoVai7+x3Ws2mdiN4JFk9eeUISKluSi/ouuXEHepexr/fOv7Vs9l+qcs
	YHfMzsX07zg3yxmvZK9iA==
X-Received: by 2002:a05:620a:2941:b0:94e:49e3:9f26 with SMTP id
 af79cd13be357-9520c3262ffmr1112008485a.80.1797846152047; Mon, 21 Dec 2026
 01:42:32 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMrKeeFe7BYfWAecjC+adkWZtB=S=N0Mvc1b_n7gerVH2Uk6zw@mail.gmail.com>
 <20261217013623.622920-1-willemb@google.com>
In-Reply-To: <20261217013623.622920-1-willemb@google.com>
From: Carson White <carsonwhite060@gmail.com>
Date: Mon, 21 Dec 2026 18:42:09 +0900
X-Gm-Features: Aa3M54ogJnwSjtEagtQrVW6dguhIXEeW1B_Z6dNm2-xB_I5TKNhUEo0seMYJL0w
Message-ID: <CAMrKeeHq+zWZyTT=y=33KiR+mUjhYrQEVhvWJL4GaBc58FmeBg@mail.gmail.com>
Subject: Re: [PATCH net] docs: networking: ethtool: Fix the C33 PSE substate list
To: Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
	Jakub Kicinski <kuba@kernel.org>, Kory Maincent <kory.maincent@bootlin.com>, 
	Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Willem and Kory,

On Wed, 16 Dec 2026 20:36:23 -0500, Willem de Bruijn wrote:
> This patch does not apply cleanly to the current net tree. As a result,
> the NIPA checks could not run. Please rebase onto the latest net and
> resend as v2.

Thanks for flagging this, Willem. I reproduced the failure with the
original email. The diff --git line was split in two and the tabs
in the context lines had been expanded to spaces.

I sent v2 to myself and verified that the received message applies
cleanly with git am --whitespace=error-all to a copy of the RST file
from net at 57f37cc793dc. I'll recheck against the latest net before
resending with git send-email.

Thanks for the review, Kory. I've kept the same RST edit and
carried your Reviewed-by over to v2.

Thanks,
Carson White
