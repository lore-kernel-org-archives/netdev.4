Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307749;
	b=w0Z0oNq8uMuhAglFA0Edy5bKcUrkgbQgoirOgGMJ2YKfU7AbroMpcM4fGdcbGoJa6X5m
	 OVZT2BH8x+78rvXD9FJnyJIVGirZE0Pxdx7sIT43S59YFtZE2vurZBfTPhI842kYjZMlF
	 h/7bmZFSEzKEoiOpFSeF1wFUJGlMIgMKNq7po80jCOa9yY9Sb6KY2TyDohlhVPW4m4WvS
	 dwgXNqA7o/g8CASGw8hhi5PDG1jMspDuSAMgeF6xGFE7ECEQKSGdQSt7/0d3LTY5xBltr
	 rIgtRjR3MdelH8FkKlvPznPnnh97myqX2ap/GSErI9Rnh0SvWF5hgSIrkmhbXb+QM2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VqVDAmr54eQq1VGa+qP/4NWW3lrz0d1umXadG+5L378=;
	b=D8EuIcZtd0kl34D0UaAAtPBE9qg6/tbA507WWJOwXibPMwXtzORC8wF4Bqi4ijzN2Gld
	 /+eM48spWBXQp17VXuYltXLeIw66cPdZmWNqtKKswKjjWqEqOWpOV/K1uXiwdffxuCwXU
	 aaNQSmiw7LAy3LfIx337ZI59esizbxpoxwbJr/3gpVBuEmv5efw8fB5heeXyBdlZrFXEf
	 yctDRl7t5Rzypyigniq58s/wWjuom92YNA/CD9V4ZpSUY+9WHKEhe73dP3pcAz2l8/CXK
	 u+nkp23BGSQqlXHPYgWPiAWWu16b82bD38FRES3Ncf54V9JZJnynBgGkToSUKIQX+OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KdYi5WMr;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C60606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 14:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74C60606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KdYi5WMr
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b5aabaaf5cso694992a91.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 06:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307749; x=1796912549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VqVDAmr54eQq1VGa+qP/4NWW3lrz0d1umXadG+5L378=;
        b=KdYi5WMrHdujWmfs+sl+IsdtqXOU08/x5LsWrbq+UWjnFRM1E6221Q515Bvy0NfjXX
         yD/rJrQ/5ipzkgNGSxk6ykdlNgHFnan5IYKeEPo1xInzWcQWCg9ra10C/zDmnTCbrI7s
         DMjo3T7Q+dLxLmhsI4MWNDlp5iJkpEFsJAwQSVFXc6dog4CD4DQxjCen/vLnPcrcTqbG
         sOcgon2wYI2tk6sJJq0MM2HRJIceoJHOxys2hvqswzx/9BRtnG3R8pN4eBD3fON/+yjY
         6LG6A38sprJJ4i8hfP62fC7TnQhGK2LoF+h7FPq8Y6E35PNZ/nRo3wMuJ+O8DVokzeuM
         PLDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307749; x=1796912549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VqVDAmr54eQq1VGa+qP/4NWW3lrz0d1umXadG+5L378=;
        b=kcmjwLnB6XWoI6VRKRQLh+NYNYIrPsuouWyQfvPI+UNB7q/1YR0tuGgColhzB1Re6m
         EQQll40Au22R/ZCLSiKIDwKQ2QuqQHT07m8xSD37M0S/gETANd9wjVrlWgTHbd1l84dU
         CfhU4K0NOqwgUuXqIBG90Dqjtpl55npBD1RcCXB6uW5aSjEjSqasomu43r590TXrIBIT
         2qQYGtEZYd2fRJbeIvMpiN1yEWV+kgH85Vtz/OL4wftRcl9YURYY6t+iuBRv1YSW6wMl
         19HznANz9YNNgrHyox6Ghk4OrKchI0OzT2sybetBgcstIFOt8xkH9inT1Wm4Wrmn0Vnz
         roLg==
X-Forwarded-Encrypted: i=1; AL+hErGpdjzPb9EeKcGqZwgSkFVavWGHW/GwMfu0z31MqIN1CCj5vhoEutGRWxci01lGuMoq5+U3SrI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tOBqLfojexSCWC70Pi5ieLef5GfIbLicg7FoSAqR0TSgFuvRv
	cZ3oO4OkHeOGS8+EQbQgreSU4zv9hmSfeMl846Lj/BwdGH5PZbwc+4f74fmN6Dsp1g==
X-Gm-Gg: AZFdTZepMHWY2SiNrQG9tqHfvIdBQsvUTcN5BpDrMS9HYe9cTQmERG4MKzQYyHJokMc
	n9R7VlMOq42OPe1t41F4sefKifTTXfMdhsxMsVtWtco6REwIcijH9pGTh2yUiHoKDf2zYWrxcDc
	5115I0JEYgyhOkn1RrwuN5H7rq5SCS2p31RgbEUXlSQ8yhTYRdVpYb33kkesOMVfF/WQRoz/e6b
	ze8pZrv/306CGtNUSCcSp+wdhKtN672511KNElRYrEZ5BFzv6HmOrErK0Gvc1OsRCSV5Y4sc7FI
	AOwbfUvl53imKGob9rKES++JIDSeHh3dlSlkFchcwveR1NvSDsAvhzl06V+H8+k9m4l9jKoINlN
	klrewdsVZUAuLdkUFLEQD7k/W/5lDpMn1MjvV/eAb9YQmvQ4GSAFyeov9idcdJgDjghPXffCGeC
	di58V+D291ORrLZ1Tw3ruktE+844bD/dp6I8NUwect32M6N7OB6D2bShB/KGvGfZk4YnRq+sAoP
	gutBKXHfrm1ZjJ5UASOY/om0uiJ8YaPXlkdfRB7In0AuLh+7fTam3/NINdtb15UdiWyMoyEpF27
	a/+7BWOQom/PblRtQ93S9g==
X-Received: by 2002:a17:90b:388d:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b41cb235d6mr42243987a91.56.1796307748691;
        Thu, 03 Dec 2026 06:22:28 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::243:a1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7649efbsm4598064a91.3.2026.12.03.06.22.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:22:28 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hangbin Liu <liuhangbin@kylinos.cn>
Subject: Re: [PATCH net-next v4] selftests: net: add tests for the QRTR socket family
Date: Thu,  3 Dec 2026 19:51:39 +0530
Message-ID: <20261203142142.15883-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203122145.144381-1-muralikrishna2444b@gmail.com>
References: <20261203122145.144381-1-muralikrishna2444b@gmail.com>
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

v4 still gives the qrtr-tun test endpoint node id 5, which the AI
review of v3 pointed out can be a real remote processor's node on
Qualcomm boards:

https://lore.kernel.org/r/179630210271.3146.11727363632224442979@kernel.org

I'll send v5 with that fixed once the 24 hours are up.

pw-bot: cr
