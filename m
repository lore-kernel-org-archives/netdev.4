Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798358896;
	b=Af99XxgOXU0B/iwuUcy4lf0zdtAR2mdvP7/lNKzKTfZnPa95t5R4IFGagPQPtQ0uHdnl
	 AwHyDldi2UHQzCLOVF1zF3CdZYYlS+2AZJcIQsR+2KArxDcUcW3AqBlW0q9trx3k2cw0Z
	 2NY57rXAaK/WGQ8ZLTTkZGnGDcrijCHs5Naqp5ak7XMXjj+FELifDvFcZotUOdSzGR29h
	 qVQbA8ttuyO0FsNxbx5p51Alrl5xOreJIK70h6arcVYwIPeIjzZ7VrVto5LybtdxSIVYh
	 PEcN/7+/HCQZkkVE7qCmoeAAe0BT5cftcGHPXDH9PJJkoYL6M+1XdivLUAmYQ1TvPng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798358896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=O/XHRYbbOzpWgvVhqHqdb9ibHYMecSNLEATAOBQiyRo=;
	b=nCWwjSc4QS3JlFtxlbLlUz/CyjPtMhwvFeiZOH6/T2v+f7w5WqWAMa0b2VqT7U2+cstY
	 67mOCATsDw+Io1CdOeQs/Gx3Vi06/PMihfuOFxZyhNfhK0c6/6oSEVArzZ3ao3XCO+qIp
	 uGpAsqb5VloJ5G9bJCrRMwsAt5dQ6QXTueO9K5C0MBSm5Q492iUyzPPyU02LedXl8MT3i
	 MJuSN+9DKp0Gc5Jt6SmpyvChenuDIgugDyzIV/Yi4PY1RP5DBNs7eF5/cvxI+PfaSrQEf
	 aFJcgxQDjHRMvFMD2NRQWWRlYJX3AfFfP9qDmCF85xnILGIwNqsXYaKykT/0mL1Srtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="umhx/imU";
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F4FC606A31F
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 08:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F4FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umhx/imU
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so2153705a91.0
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 00:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798358896; x=1798963696; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O/XHRYbbOzpWgvVhqHqdb9ibHYMecSNLEATAOBQiyRo=;
        b=umhx/imUX730HW2kTDYf0ia8jmaFzTtDtE21hCx3SJT6cmKTm0RArzC122h1VFybfd
         g86plcr5s0jSXlxDMZqdxM1Mic19hpa7nwiXpk+YQ6fkH93SqoAQi75J/3dL4el9Qe6b
         DLH3mzX87AQFHvLwVqH0mp1EmO0G2PgswcybDLj9zqWjbgJCO5NYJyN6ENkqqFmEpuPz
         amebnEh09hkO4WSCDmU09nKC/OgLIviCbXdFZ4rHd7sH64OCu12Up5cTkG3S9M7nMere
         G4NRF84MsUmdnta9SdxRZkL3nqinkQhA9o+gej1twvvpvql3pUjHeXLA19RfZJR9Fliy
         kUkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798358896; x=1798963696;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O/XHRYbbOzpWgvVhqHqdb9ibHYMecSNLEATAOBQiyRo=;
        b=eMuhvQFAX8byH3obhN0AiTceG3ZrAXbxqgqkJ11g2NWy5toXdrjw/Q40+wd0gdi9go
         c/SmwqwBC2rWuAg3puoUWuYPWXpoQOLgeCwSHZEeqSnImxEQGZY9yuMnVmUeTQfA3iGX
         tnfMBLbYgKfnwfWgrF24j/NAkUS6wneJpT00m+BTZlQUa+PEZmoThhFBW/mVojc+0Nnw
         l7bxjXWL4fpsLixroGqzoWGI5nY8P+dcW9thBb2eyGeNclBwI2MUP1YeIuJoP+mifv0R
         58h66gMLlSRcJtf+tPquFW9EY5r1hIN4uvttKfeeE8Hf+2CZhjU7CL9kcyzs06tv6wqB
         ECmw==
X-Forwarded-Encrypted: i=1; AL+hErGDmTwv7VXRKPQXgZXsq3hXqDqUVNGNjPn7tPSTjBADeFNBtwzJ9v6XxrSDsspDfwmHA6GJCNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1FLx/NAzo1tYiJevdcj+G5Q6lzOBb81qO1ooPOBbU+KL3bgn4
	aeZYCJltTCskeh01E57uCjJ0yHR78W1h9z58ung86/Q2c/UgzX68vrgi
X-Gm-Gg: AZFdTZceKOGo453pgYMtrNmhMoMMHT2xdygUrm1sHoqYO3YNeRu35L2uu9tUEwmEJU+
	u2j9XMA4+LKvwmUfRCEPQvyG/kbhadKmp6u0oewThpr2JXBTXKSOn0rGk1JKewVKI3rEkHrcIga
	ZggfDSCb2AX2D4fYLIo2ueFfW3Dboe7fO0a/bxEzPb0PYWVypegV8bDRtxL8REQXvdUkb22YEv3
	wdDJirwGKV5ki9mI5YL1CoplnJ62wqa5YUREw5UFk6P3hj/e2ZK9pNKmYESFzw+wmdPyu1xxJ/4
	auM+siGOgS/8JJlo21pABowiZ1oABlM35XT2e4ulYiKl10VwBbKaVTbSIbO2v/VzpGdeh85sORR
	vNGIWQzHl1ngrMUErUY38cmtPrTfqtjKbpfWE9tNon5Su8WPF+Y6C43CPNjVeS7n8BUfR2rzCPf
	kaJ6wNrvmKrt/WKLRNfXZvL+PuMRsLy2dISlNxdq+N8m/Fq+mKizDt9x8/8/gMm1DMkYDIanxSD
	gi1G7q7FYBOY92jTgS8bT5V8/FWOTdk7EZJcEavbpbqVvOGUPW+kYNUaJgQEdHjb5SAJLjKcW2a
	aggohGtEkRMSON6jml3cJqZBYrWZd//+9fBgASm4jdCn7mjleW1qDSB9QnQS4Q==
X-Received: by 2002:a17:90b:5806:b0:3bb:9c2a:a259 with SMTP id 98e67ed59e1d1-3bbbb4a13cemr12638650a91.19.1798358895798;
        Sun, 27 Dec 2026 00:08:15 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm33082280a91.3.2026.12.27.00.08.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:08:15 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, aleksandr.loktionov@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH net v3] ice: handle 200G PHY types in media type and PHY type dump
Date: Sun, 27 Dec 2026 08:01:16 +0000
Message-ID: <179835847619.1229266.15363582470161065951@gmail.com>
In-Reply-To: <179818189086.179043.16583790172317675141@kernel.org>
References: <179818189086.179043.16583790172317675141@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

> Is this enough to make advertised modes that include 200G settable?

No, not on its own. ice_speed_to_aq_link() also needs a SPEED_200000
case. I sent that as a separate patch on the same day:

  [PATCH net v2] ice: fix 200G ethtool speed to AQ link speed mapping
  https://lore.kernel.org/r/179800900787.3076131.17741693885420815262@gmail.c=
om

It adds exactly the case suggested here. The two patches are best
applied together, so I do not plan a v4 of this one.

The ICE_CFG_BUSY and link info issues were there before this patch and
would need separate fixes.

Thanks,
Alex
