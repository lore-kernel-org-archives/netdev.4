Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797652952;
	b=li9K4G//jYCk+JJdUDRiGf2Eae9Be39lfnJLHMkfkkaqWdY8obYJfhIsvuoLQgxch0qg
	 HtHvwVUothfyVD8ImZVEGCKMNyZa5FgCu+71UqJ6zpAwOOBsnbKB3CySpKXqthj7NDxP7
	 +Kj48+6EgbqSoqZzwGwIAIxXkUPM5A6Xpnb3Vregea0nRJ03JVity/LghCAXqbhV3kx05
	 etdM4MfxdQqigo+PAFlrrkLqXfy8qOoKL7Y7lSIcRaRRwvpV5ijCT240hS3bJHkFvbYjM
	 g34P3ejD9XRUUB2ZL9I0SP6cqkgDD4SN6cGH4CpWUhzNyH1LK5nPnDb6VqsZurhsqFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797652952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=AJfg1xtHrrSbcJEyWUFqJ4m4JyYVoxc2PF9DPhZlVPc=;
	b=SUSsmZX5SdjENi+CZSfWEeNEa/P+rah/oqNgrbseVmg/FATKD7EhfNcUN27omCvstwQK
	 IXN/5aD1KG+LriWBztWMKUReb7gnU3f5u2pDokmJXp+RSyROlA2vbSRPvq4reV/jclhHv
	 TF5pPG+lak424IoUUWA6NoWQEeuzKeNZUR/qonUEbXGtRsKyyP1VtTHhuVReYwIxkocfP
	 6Dwv66CUBF7WpTD7muLBwdp/MT7FKPmEcEIWO1zjjghhVGqcYPg8JC7MMtJ9RcfYnrju1
	 Lf/kk0AzA27+eHMtCcyqx2Ae0tS8vVsxv8je9cBMFVWvo8M06xLf/ULxHRDWIo8Hniw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXvO33QY;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7AF606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 04:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A7AF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXvO33QY
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-844a8bf7e25so1584317a34.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797652951; x=1798257751; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AJfg1xtHrrSbcJEyWUFqJ4m4JyYVoxc2PF9DPhZlVPc=;
        b=dXvO33QYEA0zPLfXdvobt8zVPihdc0Crtv2Af+HTgLzElNZkiaRZjFUgJbKBhRgn4/
         dAWd7ZBGKTXlRELNTiEJoGvb2b2E6scOlxrugxSWW5tJXedTBEXofGCql/iwtC30PfZf
         +MvBsEZF4q40JQJbkpYT0GzZnGQyMZ4vtgCZ5FFi1uaLLG5rIVJvDBH3mnL5y8wVRiry
         pY5tsqc4zEnRudcB6rmAmskC9RFUwtlkWCw+UNq9+r7MazxQa1C7SI5Hp9vOCKrAt8jC
         OhLHLV8jsjfhptKNcQlMZ/P/hA1fvP/W9bGzIHufFr7PocisEzd1/VWoxpzc5SST4fGm
         rzqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797652951; x=1798257751;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AJfg1xtHrrSbcJEyWUFqJ4m4JyYVoxc2PF9DPhZlVPc=;
        b=LlzxDpBaAhFV/Lj8+QG6hg9YElWYmcTFkRf5HMXQO7qPZTWbYsfv5ufR2arWmnRAaH
         laZPriPQawS4HjtkyiuOJm4bWSRl5ZQzaNfEP0hNyN8fvQZC+jXOL5fgqkdXr1Xat5KE
         ofBtnPq+rkbhZj1/9JnVF5D1Aklo2hed0ZRh6GLP0dmYNEFw+fRa1GtzU9mOLn3sjboN
         /fYZvuwsVkJNn233GEKLUgBUwxDm/bZF3EnWaEh8NFANO/Ez9I86tqXZoZscTyD1Uhkt
         5PEuPLXfaTdvqExdTmbBcZDh6NXuXAccHInfTDm3dcEywuOSqp1Kltv3IH1to+yMaUqC
         oeYQ==
X-Gm-Message-State: AB4q+uF7Wz98a328ZskgPjXmnhIQSxhWoJiJCKHw7tStbwUAoGGvtS+1
	zWM2kK81uFHAAhdgOB3MSckEwtMaYWlXwvPZalvRvBF/aC5uHEBxX8Uv
X-Gm-Gg: AZFdTZdzjay3BdKgU2PySTeIwqKtvEIdRrNcFj/X9d8zhU3/VI0k+juo5dCkyJKhJ8p
	zbQ5Zn1C/ZmNa6azgZq1xlHZLsL6FA4viQGGaYHbC+Y4zEc5u/cIG4sO6nxUXTbbve5W0K/0DZs
	h3sveiZ3g3drU9iWPTaDPBaqKFcjirxRHi5jKyuvMtY/O6ke4buO0hapcCGgsd0FAdDIoN5tIHw
	n9FPrpq8BJV8Y66i2vIkmQJccYiILdM6GNclc6IiGX/Xb7P11q9GkUcv3WB4a4ko/4QaUBZZhAC
	SDa9Jx6PSgIYQmxCvpanhGwJrk9RhiOVPuOaCp4O1PwRHtyCZBHal1LeV0Rz79px51S08Es0DXk
	CxWCM3Jmst9raaReZQelCAf96UACgvsvomr+S0qrmDENsbDwe7phnDftj4NzQYX4lkCnQmW7oVD
	SIn3ELyrOk2oxNE+6qIkjGQBO6/pWNVtKUJ/fYd57M2gsqE1wYLEyu4gKTe4+i7GLTswItUop9X
	Ju47lG4J3jlxQb0s/AkbichA9el27bRA9xU8FPpQy+Ff0bv39i0G1qJduBtFe3LJsDmjUa0Feu+
	WtC/wfRREnNmOfiDRPBz5EhJyrcvWXQg2DiEUyVUSPqNk52lG97ZmZKe94XzeNeB1q5AfWmn8BC
	riixod92FBy5zB+5dg95kP+X7BISv6FIAmh2baj3ikTBdAcowU1ZeWKJ2HCX6IAPNQQwz5ADGki
	6TzG5510LpUwYUf5Ff8408Zwi1PPKcXTsQbDmuctQlPblT9rVhEka+oH9yV0KvnCXJXMOboB2U6
	kzV9bfu3f6VHNJLv8Ko3HVm7C6xdY1wtFJIlJ0PejLXCjY=
X-Received: by 2002:a05:6808:5086:b0:57b:4eec:7e78 with SMTP id 5614622812f47-58542f1d419mr544492b6e.40.1797652951481;
        Fri, 18 Dec 2026 20:02:31 -0800 (PST)
Received: from runnervmee2he.npuugbzdtg3e1e4dlyechuzfid.gx.internal.cloudapp.net ([52.230.180.0])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cacf9dsm391707b6e.4.2026.12.18.20.02.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:02:31 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 Re: [PATCH net] net/ncsi: fix use-after-free in generic netlink query path
Date: Sat, 19 Dec 2026 04:02:30 +0000
Message-ID: <20261219040209.3002-2-ylh440104@gmail.com>
In-Reply-To: <fd9dc38e-94c2-44a2-97bf-517021310808@web.de>
References: <fd9dc38e-94c2-44a2-97bf-517021310808@web.de>
To: Markus Elfring <Markus.Elfring@web.de>
Cc: netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Markus,

Thank you for the review. I have sent a v2 that uses goto chains for the
ncsi_dev_priv_put() cleanup paths in the netlink handlers instead of
duplicating the release on each error path.

Regards,
Yang Luohan
