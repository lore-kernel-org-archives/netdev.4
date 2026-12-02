Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212673;
	b=ydpGSfDKrIIohLdtupG7JFGeWQU3uyI10xSXW05OTrWinoQ9XzfrDRn0TElskeUILcbP
	 d9fNi78sBitSOXjexK2Kg39+sK6Lnaet8zIk7tmByzlSW1veiyEgiidUBh6xnoSPcBj7b
	 cL7Z0qnA8DssVHoiVm0pQ6atANtySEAltJvFceZdJjfJG0/ytQTKjhLRZGPWYhS/ZjhMt
	 AzdeOGZyULz4NlcWb+3FMzYszQuUTUR9sRI6NMfp//P9zdtwfV0+QNqpnq1+DG8QYCrDM
	 y2s1FCofNtwi6KorCtckY75UX+l9r7bB4O0yLhyWxWfjVOdEBX0hMXuOl/N30OtppkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/6piv6mywrUQ13x1dEpRZyAs5gQLB1OZ7R/glDh7Zzs=;
	b=rHSWUyyNUgepbRoO6m2H+u9anFWgCpU9eaE7qfDhj5ULdySfPWnrWgSjiJMonvDuW7d2
	 2tF2Bf46X+WzHX0PZu0bUgcrit8gIfFGX+6G/J6VjmJO/ITEtUgNdh8Xa4dE9qdxuc0z0
	 rLFtRn1m/ps35PQn5m2lkcI/irBMASUdKOrwDq+zDSjG7pXNZgMEh3G0VfQlQcPcZL9su
	 /iTAzvpt64fYo1/FLwrJNI72O1ycZGJNyW9oMy/ZbwIAfEV2WYU4h5oU37P6rjWQk+Dfi
	 +8/pfhkhkaz4S4q/4iZObY1m5EiftioNcu7AWYcJHuXdPEPGHVGtDxx3rbEb4i/WkgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uIcIJwEd;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D716B606A323
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 11:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D716B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uIcIJwEd
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-36a6ce64b95so4438784eec.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 03:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796212672; x=1796817472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/6piv6mywrUQ13x1dEpRZyAs5gQLB1OZ7R/glDh7Zzs=;
        b=uIcIJwEdZEFGkLUpTOazpE5yjAXIhX899kmGmo1jYjld+BVA6CxT/1GTKeti2W0o3R
         h+z1gBBXUlvRqT/H7IcaLLgw56avXGNOLzKhlrKeI+nL+kagD2J5pRbF7Zy8GAb/wpkW
         hFMnXlccu+aI79nC46TEMSVogpXPFaaNrg7Hq6u3gtw91hsP2bPWHIq/vLciggJvaZWI
         w92XqDu2XquiCsk47/IlBXfacOL8DvdhUoXZCn6Pj3SLob84bJ36dIGNU8/KSB4SIjTp
         elrm2xSAdPLHIU/mHBFjN6XqTAk6nIkWBs2Gaw1Z5LTkK88pul8Q2210FiRuk//1DyEg
         khNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212672; x=1796817472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/6piv6mywrUQ13x1dEpRZyAs5gQLB1OZ7R/glDh7Zzs=;
        b=J80wDAsL1fWJFjOLye9rhr0EjnOed1XAuNjLhaAgdoq6/owYCCh1j27ojfJWUt7+rL
         cTWSW+ddzFAjXcOlG0P8LJa6/79hx5i+x+T4gs20qNvckD+R4+dJnhrxRRZcccvBruQ0
         L0jk7/0bi73p7ayarAeP1vqj56Mb97r1KIkWJjTFN2Kfzz3Cuu1K5EsDXZBvajmCrOjU
         09UwtzbeFxzAApKMMF+cXjUB8R/LxM5x873dzSVbsx5AgFTFt2Doc9zq+AjQiOgsg0WT
         P11WDusp4v7R262r3MFQ+mL3i4L9ToNj7LAOcp9ZNR4RFSlY0E9sZxayD7MT6BwLigzY
         vKcQ==
X-Forwarded-Encrypted: i=1; AL+hErG1TMbxp+URh98OWYVyFbDAzNfUVhLxxdlvD+7T4fKltifNPtpcZX53pBho5I0EB7RKjHY6hpQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bTvuAtXg5m+14YHOG88fohiybDKGUskwPEOcqKWuqMCqYgpBW
	f3d460EGqJ9xlGUtY2x7BGbtshHPEUB9Khc14ixbZOO5QLHaEBzhcBsy49aSq1SSSQ==
X-Gm-Gg: AZFdTZcA6FwbtMq+ykEA5ChYmYr4vXZMCyI/npCH2j3unHfu6YA2qudbEA2qoOip/mG
	els7mcY1KIBCjdHWx5gu7qKsGg32zFiu1xUz7GxWxGwdskKAVZevNe8j40e7mVyOXpZQ3UXn6Jl
	Ft6U93LtwQZurn8fBfwIf0E3A7bz2nnChlA2+B4wDsAwRPj21YxvDQWWNCtypfHT9KXTJ+8gZlz
	y3up3apwn8sIOtDnehLmnA+IE4TOht8GVTl5giknEHseDa/tEFgEzLSiQ27CrS1z/70fMkPtHci
	Zfd8ryUd+wNr8RiXMSpYQZdDsM8S1WiD46FKvlN58Kojm0PRVpNSGPKI381UdeczK+kdJD3XvQl
	ldIi2uLWtr4TWPprYqDfinq4LdsJ0r01vPqUEB4DkwXKi6XN148VQjR8CzfqX0V7wRW51O3AbTe
	j0l5oIRdkc9SCbHGKK0UJOWJMOWyM95vlLKtDOmn8PinpBTjbjEprvRBeNl0h6o2bcgdZ9B5NyW
	utqEzHGAmj7JzCls9kpR7iAY4LymuFwGCnMF6rHN6RhupL6Pft8IWP3yUUdFPbPPT9+g44PRRX5
	fIt7GENmj6M5Zbpv1nbU72MMPrLRHe/Yv0nrbZVGZGRp
X-Received: by 2002:a05:7300:c696:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-386c4bd8670mr25375087eec.13.1796212671892;
        Wed, 02 Dec 2026 03:57:51 -0800 (PST)
Received: from localhost ([2a09:bac5:3fb2:1a46::29e:b2])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm105317822eec.8.2026.12.02.03.57.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:57:51 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2] selftests: net: add tests for the QRTR socket family
Date: Wed,  2 Dec 2026 17:26:28 +0530
Message-ID: <20261202115642.255726-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aw_iRO0E7odGeg2I@fedora>
References: <20261201104515.45339-1-muralikrishna2444b@gmail.com> <aw_iRO0E7odGeg2I@fedora>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 02, 2026 at 05:17:56PM +0800, Hangbin Liu wrote:
> The commit description is too long, maybe shorter it?

Sure, I have shortened it in v3.

> We build qrtr-tun as a module. If the user hasn't loaded it, the test skips with:
>
> 	no /dev/qrtr-tun: modprobe qrtr-tun, or CONFIG_QRTR_TUN=n
>
> Should we try loading it inside the test script?

Yes, thanks for catching this. With the module present but not
loaded, qrtr_endpoint skips all 13 tests and still prints
"PASSED: 13 / 13", which hides the problem.

v3 adds a qrtr.sh that loads qrtr and qrtr-tun and then runs both
programs. Run as root on the same machine, everything runs:

  # Totals: pass:12 fail:0 xfail:0 xpass:0 skip:0 error:0
  # Totals: pass:13 fail:0 xfail:0 xpass:0 skip:0 error:0

I will send v3 shortly.

Thanks,
Murali
