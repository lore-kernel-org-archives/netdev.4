Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658819;
	b=U1AhOy9U2OEA83yEW6GUVnYufNJlHoN9FMN5Muj/EeLwaEqcw1SRCLk/ozggxBS4PafW
	 LO1ocl9pLP5NPApuc1mrCMZ53I7/E9kfukVt2miTCGDEyrkkHWyislsU6aOrRvb+r2gVF
	 oToIaSB+uowPNFNGtN5cWvnRlarniGC8OujDHc9A89FUHNG4x9UmFCT1MhcUoFQsOynme
	 D6tbCX+RDRfIMJA5+CMOdyjyRVPJCmJWPvNglR5At8bFb26mEZPFGkGJGcIc3uGeL3je4
	 /qBmN4Z4zuosgLImxks2OdQUIA2Yilllb6uuDfREOJWmgOsns37Csr3UTr3/grMU/XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NPIvgpC11BSu6TqiPExfVyF3x+62JSXfO/yHbnSrWa8=;
	b=3kwk4UjNEloIQi5pe+7uF2VEBej1iYEcz36yJ+mPO9ps1H0SohEsm8bM0SbbusiouQVn
	 xP9fUTJbvOKNVsWBJnEhowtlPKY4yeqVWks1FevL/3leeWuKsOzGV4Cz+DnDkX00Ce0lt
	 m0IfBj/EQMe5OngEWUPP2gjWuaWrhbVU8PPKrN2JgiSq/xzYDKtYSp2ezuBq1HpnleT/9
	 nnz0vrJ7xpUhJKBy+jZWzYeA1qjHxOYK7xFBY2Y2bUJTCk7tdIS2rMJBHSG4B8XKl2O0M
	 O4cCnGXqvPAVWy2tEG+Z3y8bS++HG44U4r2wBHX1sWU4Ee9uw6LWPKzspF1m1HE4CWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SAf1ktNz;
	arc=none smtp.remote-ip=74.125.82.194
Received: from mail-dy1-f194.google.com (mail-dy1-f194.google.com [74.125.82.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AB9606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 15:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2AB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SAf1ktNz
Received: by mail-dy1-f194.google.com with SMTP id 5a478bee46e88-386c336eab8so5381494eec.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 07:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796658818; x=1797263618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NPIvgpC11BSu6TqiPExfVyF3x+62JSXfO/yHbnSrWa8=;
        b=SAf1ktNzFP4qYwS9z+2GZJNLwvqB4khyUsCXsiwGXV4CqWgH/wUK9PBT1z6WxXWdKC
         k58qKoHjS8PnuZXHHjEWkovXdMxmtlQxfUAk8M/Ss5/kAp/LOA7tYR7M6vpx76U+Wh0H
         u/MTB0wHVidj4PC9n9D8rzZJ637dMCPmCMaMyQ3ynrIoVYE1dsOyaOK9hbQz6Rxg/3HS
         ZTztKr87vflwjsTJTabJZLF5nz6rdGevJi4/MIMEUWHUklrLqZKRPpkrMwRV/3p2v+mb
         5KesWXxZD1+smaQwf3DIBP1l1jcCufkop2fKPW2G1N0lFJ85oIanEup509CQZz20mnoc
         51bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658818; x=1797263618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NPIvgpC11BSu6TqiPExfVyF3x+62JSXfO/yHbnSrWa8=;
        b=m/izPQ+iC+ep1lqzm1ZUbsSTRoxBXhSTF6KbDFP/F5KJP6vG3wv+Y/qja/43Z8LUlw
         VPiK2+4JSJo1f09hw17WM3PcDFaob3X43OAXdh87Qx/py99Yhus1eMsqfb+1w2Ov6X1i
         sDQ3skCRtwXGVxBUww9323bjF6DclIaGVocTQiVE46grbNkzEZ3o3rRvXYowC4IQTm5S
         yP+zlPS2gDFMgYM2NC0e1wX3VT8HtwKQsdzqUWc6KIlm5nPYJzAqId+5WhECIdS3FFNS
         wPIOQICHIEsSikwEcbfPb3vFdQJ75R4eefNBj8zf0Uo0+T0Q2mNuTIQk3W6a7Wr16CCg
         4fGw==
X-Forwarded-Encrypted: i=1; AL+hErH7OYq0ybov31vJqBKxBvF1INqU33xBGBByw6/gZ4Gw2uLwnjmM7BzwDayi3w/VL7JLIqIed5U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc2+l4aiXea7/Crn6Cr+fkiLUO+UpzHsTOHvtQNrM75sGomhzM
	V8Twv0x+CiaOXyN6GY69/dqznkpQe7ljv5zvEpqhNvMjBNl1mDtTo+M=
X-Gm-Gg: AZFdTZc2Rk2M46mAJsW7ZIC8Us+rwP4xb2AhQO80ZUVHOfkBflyusFcpJA3wEBzfzG8
	yGEnUeIzIBatuSCUSqyuoosLyvskJbuq0np592H3QFYspbr+FTnhyHY5DLwmPux2l9gOrqGWs+n
	cf6zbLy+hQnX/QEWnKvIUk3Nr8epr4s9CY/tjYxkCX14dyE81Ba7oAx9PQgDxtoAWz65UqO6vsx
	RcYbXa1YAtKlhjRVFiWiYCvw6OqpCq2eAnfs9qdio1H2J4myJ3YGzxK7Xc8Bqrpfpt+Z6+5z8VU
	bBu2a4ps7gEeN7wR1Z7qCMx6/9j2mkLE8N/pGgADByYhH+EYPpKNrgMT3jOiNW9kiYvHtOgWJzS
	VL4UdgfaMuEpg5g4qk3yyjkscy9gI7z0muulXDHZHINHPWaaXTNCxOE/0GvX4hfn3xqNCw4V+5L
	JwB1hI590XICVvfAmIHlHHjnfOHyP40JfTXTaRqoPaM9HC82RV5o9ZZonnGbThylB96Hk2I6tKS
	1c894z2cCsdp9H+rLHn0mrACqv8Lvfl0Yl7s4INppcJ4nxKcmcrZfENDIOzbgXQ2BZNozYYZCW3
	Ea2DlVYiqSQqNVDuO597KTw=
X-Received: by 2002:a05:7300:dc10:b0:384:a3c5:35b8 with SMTP id 5a478bee46e88-38742cf7d1amr18686481eec.8.1796658817682;
        Mon, 07 Dec 2026 07:53:37 -0800 (PST)
Received: from localhost ([2a09:bac1:36e0:1f38::2a7:a7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm38991213eec.17.2026.12.07.07.53.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:53:36 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Alex Elder <elder@ieee.org>
Cc: Alex Elder <elder@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: ipa: ignore BYE for nodes other than the modem's
Date: Mon,  7 Dec 2026 21:22:31 +0530
Message-ID: <20261207155302.420959-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <e2d04315-696f-4a13-bea8-f6f2ec174e4c@ieee.org>
References: <20261207034316.310232-1-muralikrishna2444b@gmail.com> <c01c9748-a7c8-4c24-816d-540095beb7c8@ieee.org> <20261207145119.407849-1-muralikrishna2444b@gmail.com> <e2d04315-696f-4a13-bea8-f6f2ec174e4c@ieee.org>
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

Alex Elder wrote:
> Since the first case *can* occur, I'd still say you should
> technically still break this into two commits.

Makes sense, thanks. You're right that the first case is a bug of its
own: a BYE in that window can clear indication_requested, and on the
initial boot the modem is then never started.

I'll send v2 as two patches, the early return while modem_sq is not
filled in (checking that sq_family is zero), then the node check, each
with its own comment.

Murali
