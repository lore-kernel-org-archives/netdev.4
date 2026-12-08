Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765527;
	b=TnSigxZTHrwhRyYzsIAqws9yb9s2AoNLdhiEkaQfyfexu92PLpz8SwsOJ5731JOgbuOR
	 bSY/HTkcTBtAY+JZo4IpCM7whgVy/vVKj5hG/a3yeyCmal5RnMJqY6HmIuJuN7OZwEbb6
	 vFQj+sTjJnJ7i/1EP1dTd2a+kY8gO43pxA38TlyDPR5lrq7cVA+bS8nLR33u4DtwOet4r
	 0umfY5Aikbx+DkV3Cjbp61jdI+L805RyonPcFUXspX0xlcqv8HER9rPfk6q8s/IOKBW82
	 /7U+I3Zbs8qIEfq+DFu3QzsZHsG86pUj2uOL9UD02a44iu6N2e30+Dg7CZqIg7b1O2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+JeEZ8sOY1QDwZLVz0DAObKtFKYdXWOI83e5T7R4tQA=;
	b=s5gSrfR6JLYXthH5w6FL4YJKIBwVYVNJwqI83udJS0tIFBnQUb7uRTbmclnmMmiMnt7Z
	 9Azr66xKA5t5bKLzamK606iIs0wAPVv3WOPhfXw7DwgZTilndRlWxRyrQ7nbaIDVAgirr
	 5MGJUXEJ/oln5J36trlkI3T/pqjGgslNE+Da6/DHzkLrPhQIeUtBxWMm0+vyU73TO0l8q
	 /LTYxRaj2hENtehb2nL/eLklZFlWZ2Cw4u3faAsqOux52D8AW+sgmRCmblPkLWjZbBkwv
	 2u7Tlm3CbeyXbZ1zeNBqTjJnwBT8QuAHUUpWuYLgCuzbywft1pSzdtxPvMN9rB8RzqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=JdkQXUEX;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D4E5606A682
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 21:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D4E5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=JdkQXUEX
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-389b2887035so228916eec.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 13:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796765527; x=1797370327; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+JeEZ8sOY1QDwZLVz0DAObKtFKYdXWOI83e5T7R4tQA=;
        b=JdkQXUEXqWDap17hihYv45P3fZVt5Yp6SotE7bUsGMhQhCWWEKuAfVsMeZjdjxSQCb
         +8pij2T2LmMfSfzaP7EIrxAbaSHJ7MoMNuKATCLdL4LkxzmtONnl4OPZCVeTEK/rIEFA
         e32xqVKac+DumOGI9NdoUsmYNI9W3cN8BwH91cLaWMF3tpGcnOtQapohTrhLn7Dk1I/E
         Opcqz4/pHFKuBgv506aCeQuIHcQc4GyQuupI0cLT/jebq/ifct8fdN41fQlsbcSVTWFo
         PTy90ajBp1o3KoBzkQ1Mr69GxMZG+cjCIaP7A1XNCxXnuYmBWWR7X4BMamVK/RHLV3n/
         XT1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765527; x=1797370327;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+JeEZ8sOY1QDwZLVz0DAObKtFKYdXWOI83e5T7R4tQA=;
        b=cSZrpmA+hBcef2aECRgapLPO8SjZft/TQLYAr7N+eo4depQNCFA//0Nc2/I4smYBfu
         GpJ5BLKGyE7bJ8K2Axkf3CRWpihxPLDSKIrFnnME64U1dP90mywDhCnRga3Ra+7vcA3l
         bVGfgvE7QW/7gx0gwHeFAfhcVdTpl1mQHaziXS1wz4Bq0wMNRjeM+0bv8PirmWqse7zQ
         AGS0DJJlNqC6asK552w0sfgkLxYn4nsXCeiwrTjnfF/uW97FhL4IO/pZ8H7j3PLpSNgN
         hGFxW/KtE57Xkee0BF3x8MWIVEZrMDEI6pV4TscF7irskHTz2xgkuR+14AKIJMt9PUVI
         iWRA==
X-Forwarded-Encrypted: i=1; AL+hErGaN0k2HXSL0wjsqz8gbT0X6YpK9aGJUZrIaII8GhjUBHGu38qJUR6N5GaxmhC1bZ2vDAJh61I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGG8K/Td7qJIHlCCE+haS+LeLxCpcPX2ticVwS3n3cdsXQlQBRY
	6jhf3gPMpbDD+tz5+6UiNhTksS1CLN1xDKCXJGgITzprxTgjUG7nP6uxJvAT1bLhakF7
X-Gm-Gg: AZFdTZfQj4+OArAL1rnqtUCVg8EzWsi0unD/4CNMdt/5eHC2FKix8A3NG+ILvlw4M0Y
	a4yi/Ct0NqO4pv+Qvi1ukENqwOTFDADfviMXYeMySIPh52+0yLz2PgLLZ5wX16yafPfRqBjPB9c
	CCPynXuNSnL/HyVfNoMqFkI4p9if2HV+GVFPg9k5XO247GMuP67NVQKyp2rxj1jmOriYMALuxe+
	mWi1oCcT4ywEyZ+KKvWy/fkA0/bSsAd70ZNFK3vjuFFQ6f5YxE6QSs9baoiFgC+QW5QfM3wnhuk
	AFu17nftSux8FQ6ImKJtUuRjKL96Pfwdd82bvtcQmn6YuI7Ugqbvwer4shaTEI6OGwiabtxinWv
	DnoVay7WoQ9eg9mzxvXy1zl9kSTcr5psyk/aAtmjfApl0ZVDk2lKe8zUzAvnczfEFzyjr1ssl63
	BfXMZPOc9ilW5mG2k/XyipB5na+KZ6mc7Fe5hwTfF6ZJJRnjtOiAKgZWZIwCd6BMK/gnAJ0rA94
	YI5fWfjnR5CdhzHq6XxGUu5OeojPW1vodqLGk3kzORg/knpwI6BKgw7anx09M+FRziWqdbmYlmk
	X/rOyxggLyNes2rLWNUhtjFuCgZxNMkONKNOS+c3IjyEnJG6l9k2hjdTWxYLUHJ2jjOX71m6KBd
	IyAiX1m0YXYfTCDAbSPK8OHvxr3GBqoPdk0lDoxIuzuXjFQkHRUKgxF1fJCpfkMMlHvBlgUUsfq
	fVY1QdnjKKXpXHke6/kQ==
X-Received: by 2002:a05:7301:f09:b0:387:2d4d:596e with SMTP id 5a478bee46e88-389bc5ec45bmr610219eec.38.1796765526332;
        Tue, 08 Dec 2026 13:32:06 -0800 (PST)
Received: from gx81.tail3ecf1.ts.net ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6af15sm630056eec.11.2026.12.08.13.32.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:32:05 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: bobbyeshleman@meta.com
Cc: netdev-bot+sinfo@kernel.org,
	sgarzare@redhat.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	arseny.krasnov@kaspersky.com,
	yudai@ikotaslabs.com,
	satoki@ikotaslabs.com
Subject: Re: [PATCH net] vsock: avoid narrowing the receive queue length to int
Date: Wed,  9 Dec 2026 06:32:02 +0900
Message-ID: <vsock-followup.20261209034533.ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <axct9QPCql78ef5C@devvm29614.prn0.facebook.com>
References: <CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com> <179640224249.3305.2809250812772533091@kernel.org> <CAN2NGG5MQMDDwCmQRxLEwOCpjKHRPv6rhhnWFo+v0+4u9kJcjg@mail.gmail.com> <axcF9lQeP3CMkhe6@devvm29614.prn0.facebook.com> <CAN2NGG5VFcWfZ784KkdH8RRmzumwBVLWxs1by_Hs2FUEwUPbew@mail.gmail.com> <axct9QPCql78ef5C@devvm29614.prn0.facebook.com>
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

Hi Bobby,

> Maybe if the test can check that there is sufficient memory and skip if
> not?

Agreed. I've posted a two-patch follow-up series for review with the
SIOCINQ fix and a default-on vsock_test using local loopback (skipping
when memory headroom cannot be confirmed or loopback is unavailable):

https://lore.kernel.org/netdev/cover.1796693971.git.ryosuke@ikotaslabs.com/

Thanks,
Ryosuke
