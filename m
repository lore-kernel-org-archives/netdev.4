Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795994480;
	b=48LnGAxcWkeYSyPEjyMEs1/4DEkkzOGCo2DMtCsrIwfYC8l+ekCbF8Loqz8Mux8qPHli
	 X6eH4iNI9ZIDExciY4gZu9QTPO+6pInMMpWlV+ZlPgIcBxZBnqt1Es5LUq0SXUeeCoqEj
	 6JYYPkL417eTXL1xGro7to/ERS6sJCqyQWnWLcd13sXCeQ9I/Eydv8Oj/OY4xxd6BlpbT
	 e3INci8ATP+nO6J7y1YaCy5Qe23n/kdwoeavgQQ5/YEuzXJ3HDgFWAZirW2egrtaSD/9G
	 ULsgBP0CYCQ0LzzEMa4Xe8xIFf3SeSaXum8oTgAnGcNS0kWvOW52JApkYjp9rsg3JMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qpnWEKkJraTKismWaYAjQn1dA/t51CBkHD37P4uZwtM=;
	b=UtxzgkO88xWTFnHL/IQBh6zoY7kKmi6O5EuK479pkb8aYtuu7tQQip1YYTCarvBoDTGz
	 gWeyBG/cFx+aJouXFs1gdqJ2tSwQQa7URSpQ2lSKmWORb7mHoosxCAQsNwcQc9BNhOATP
	 z6exximp9gO//ABaxQYGa3PaTeDAEcPm0dScPSuVGT9QgaF8JHRaY7lK9gYTkVkLz82AV
	 A+odPHvEc+/neEN/H47UNL2v1dUe+dzQ+xIPaKPbIdGvHt400JpGKfWGmjmwCFp+P5oqT
	 Ngmzj8iqnkpkoU4CBCJcDCzq4jB2Rl0xWF1rI+XACJe8z2CwYNdOlsObHzBb6i8orCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nA8771fn;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C790B606A32A
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 23:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C790B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nA8771fn
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38431138772so13136606eec.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 15:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795994479; x=1796599279; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qpnWEKkJraTKismWaYAjQn1dA/t51CBkHD37P4uZwtM=;
        b=nA8771fny7nkfIol+fADyn/tXKiZQ7Hqezk9OWn5SG6lVmvDW01Kg5L+ZoC35Pt/vd
         K+Ln6ADhOewHlxJY/ilcSFLHOo/DUy6fPNl86M4lfi0rrEmTOYkkwlUvd9qarCV+1e91
         Ya5bxqYpIMZpSN7FoATKFPmeXxgTMETUTYlU5rH9+aAB3UMEUGlWETr28e73nF/TMf6v
         C1dXZoEZpz/A0vnPD881wl+18oF+uLsEUh//JM7/I6Kq6TjbRGa1ZWpXd/KpOHJeRzbx
         ROLCZRjOzW9Y2dQA4gTNp245bFypitkuuL9KbcagEH8RL5L8CxULsVlN1+uZFx73MkIv
         J2aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795994479; x=1796599279;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qpnWEKkJraTKismWaYAjQn1dA/t51CBkHD37P4uZwtM=;
        b=gBk3OoFLWsrUIUCQfDe2XBAW10QHTHbrFQX5p5KKffULgEf3hgu8FhCEwA/QZzlm04
         N0Hp2W6IIaapp7H+vAq1RbUFNf2f57Gj6bRIVrl7jAqzCAi5T7/oc7GtIzPlc57+qy8f
         wC2tBzsXsZkrxDIi9YaD9pc9b7UBAzOGMW06A9Y5X2TDJCWLJbio9o4UXcwGW33sR8Qq
         gPrfPPrlZHGEVVlrMZ5/jkvNKq6kuH90VB6omEpOkIwdo6Xdazja/wJVPp2QLWPB6IlL
         jSzr22K+JZQEalI+Heu2MPU7RBh2z8LHNKS2KuIE5AcGsD3FSzkipIZ7pTdZZhHZ2koX
         E1qg==
X-Gm-Message-State: APuU4Z8ihAH+LXQPr/PRnZuqT1ODMggWFfo1VfbaRWYYpYqsjugFbxrz
	LeUKa0m333178OCeJUwU9TulxBo3h/7Pax8jHvlPu+y7mvxWceuWSV5pbwOJZQ==
X-Gm-Gg: AZFdTZcuqFb5OhOACPdW0Hpg7NGwBExZopv7CjLl37ICcALBGhYC+IWzTdxwl7XEmKm
	NZkzHs1p2myPMMthhU9O8fSFmT8KQTYQngrz9B5p8AtoxvAL+QAG8N6oTzZTocHOQxQhz6jTMyM
	YCsbYl3SWkyA9W9hOTBBgCWr31s4LogIY1ViEa0HK+hbYAd6tLHH8c4jfwX1XpCu8+3qTzaIUcZ
	dyYg+6GWyJiWhvR0SOq98tTebXy4/y8q+QpK+bCfTWGnEaIk0HxwXoDu0gHTSx6PfxKTlV6t+W6
	d8pT4uuMmPZghA9LK3tdRVdVKhEB+ZwPj+ShCfzurTuKi4co/YWQg8y+SQz/7th0NXRHX1md1e9
	5Y2FOMsFsEWNaPt1KCwUlUMXjL7mhLm92zsaOtJ5HvyehDv267e/O5AOP+m7xvNQdOP9hC6yvcr
	RQQLldEGWlt/ZZ+k4Qom3VWB+i5OV6mvTLRjCx3Y2mt+R/oXyGdbTiIbP4ckMd/YQbXUrhBUQ2k
	7yegEs/ec1tq5jXFzs8Dz8i0HE1fzmEKmD+E39Yi/8Gv8eim8Yspz8MqRX+V4ZpZL5wGMWwUg8z
	qmfTeeAhnk6M4lCRLgb9czICqP6aPLvz+QPFTBzM8o1SVd4yLE0EnkxJIwM3H3kkOJxL4aitGyW
	4647Nb6r90PB7vrGPEAfrw2WiGucLlhXU5pcVubT02I7ENQ==
X-Received: by 2002:a05:7300:cc9c:b0:386:a217:aade with SMTP id 5a478bee46e88-386a217e7cemr25423648eec.29.1795994478925;
        Sun, 29 Nov 2026 15:21:18 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:acfc:b097:c948:cd8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm84846061eec.29.2026.11.29.15.21.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:21:18 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2 1/4] tc: netem: mark TCA_NETEM_CORR present for duplicate
Date: Sun, 29 Nov 2026 15:21:13 -0800
Message-ID: <20261129232116.3399352-2-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129232116.3399352-1-dave.seddon.ca@gmail.com>
References: <20261129232116.3399352-1-dave.seddon.ca@gmail.com>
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

Count TCA_NETEM_CORR as present for a duplicate correlation, as the
other arms do. Without it a duplicate correlation on its own is not
sent:

  # tc qdisc add dev lo root netem duplicate 10% 25%
  # tc qdisc show dev lo

shows "duplicate 10%", not "duplicate 10% 25%".

Fixes: 40076f622e0a ("netem parameters to change command")
Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 tc/q_netem.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tc/q_netem.c b/tc/q_netem.c
index 0e47765b..f03d0d70 100644
--- a/tc/q_netem.c
+++ b/tc/q_netem.c
@@ -407,6 +407,7 @@ random_loss_model:
 			}
 			if (NEXT_IS_NUMBER()) {
 				NEXT_ARG();
+				++present[TCA_NETEM_CORR];
 				if (get_percent(&cor.dup_corr, *argv)) {
 					explain1("duplicate");
 					return -1;
-- 
2.56.0

