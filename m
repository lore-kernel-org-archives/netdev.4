Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624519;
	b=ieW4qpELgEMPxJRRku+M/r/3W/WHuhOTqjfRXNpvbwz1gOvIeJ9Fo4jvEB2JWN+9HTuw
	 JOI9ybXch4MaZpg4CRiGMMW3ys68R2+Uaqb3w2aircgcrd1iWXkN3hsGWwXEatYzIpacp
	 X2vzodJlVGx8TNRZZ1NDOSuAZKa8M6HhHpJEeLMHpL6Cuzhmc+cztQdo50ZzY2NZq/lvQ
	 kMOkgrPOPkKHf+qJmqJx2lo5GLUWAvO3rKeE/VdHYr5Z3fXvXVZRV5RUrhVzd4nnUAT7l
	 ILt1JmHG5AIFN7F5hPeQsp19gO5WcQii2iAqKLfdgBM+o/GSdWrDnrKvz0YAoCduMNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j7oTC50MZMQrsbG7bTveHyyyDTi/AlJGxZSZI4VD2S4=;
	b=y6qN7sYOrNQ3oeqCIXIDWwK9UlooymaI2lT9a5iHAzdmUJ3AttxD6gRrfjMAJDUhWBwK
	 P1ASEYpwVHR1PdPYuUcTcm7JGi/myKwEv/uvL2d9wram/flZToIk0EFvHX52gy9Vf1W7o
	 T6ZzmZuH5w22XlV+RqNpXKZp229daL5kY3xg8HopOl6qDBqG9fa6PoTUKwOw8iQ7Zjvln
	 LTPKJAs8e5BBLM/aE47hgh6zBQmMyS510p9FFtpgzIBw4JhQC/Oct1268cUR4p7+ileQK
	 UTQ2w/znIUjqcbjzBpnqNavQPKl5bZHp4xjxcRD7oRWAb+MrwK8RAzr4Lvj23p4MYdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="E3Zl/szk";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A73606A682
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1A73606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3Zl/szk
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ffcf1681so9370286c88.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 01:55:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624518; x=1799229318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j7oTC50MZMQrsbG7bTveHyyyDTi/AlJGxZSZI4VD2S4=;
        b=E3Zl/szkqa8fhpOYLT3VbkfnXA4613GQhJ2AJBonBLVFqR/pIcdkEsm4rLN+tjAB/f
         GJ9ZVuYZ/0U52KRbrlprWxYKoN9hfWr62TbLGJ+7skH50BNUGcXFiKB8KUhX7Bc3nXQG
         muRjM1laGZVpfoWqYlHsB1JnAhhcutjmmR2nhWcILtRDyHOwfq437TF8zo1IEcfXCGO6
         Q8WafnhwCYUSQDdHkHbtOGgNh+W2q2l1RmCGi17z6ty5zknTVI5C0M849lbRNz6iGnvS
         1VuTccCzuG+FklcATJdbfLG6N99sovIqegirEBB1HU7RF+9X8zFLT1d85CZCg28xYRcr
         WZLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624518; x=1799229318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j7oTC50MZMQrsbG7bTveHyyyDTi/AlJGxZSZI4VD2S4=;
        b=DCq4x6LQvKSENdx58UX1XkkArr5SdL+pu28/zmb4OnE/OZ5JoccXrzXpgosqgOw6kL
         oXIHuoB/mRRiGFhPd/SwmesQ3ATKJFce+VB78lxhR1ehsK5BV/14XkR37r4y7eCV925A
         3d10daqLRap3VJ20GXnzXyhpfLKdAP7AB3BX+DQt2HTa3QcsSugBwP8k+4IzCiFuNqSV
         Fgy2BNy0Ip33FhxLRRtnqbKlOVHzGhclnCRmp8x9xj1gke8iGulE2NEz+UNt6/bXQIu6
         ikXzkmb0/235Z6mB5/QZlNNMDFbYS8q4tsbnwJW3KJtZwwLdsr+dZ5lEMqvcGyd+XfdG
         wfWA==
X-Forwarded-Encrypted: i=1; AL+hErHXpZOsYS1i/DtVN4Hs/jyBQwlHA8zR6Hr1PYzJcdlDL3Qe4wL2xaFecuB8hY/MZwIu/c2+MqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfri4lx55YYSmB6XwvbhhtNfOg2M4ejNUm+h3pObrHN1d3pPkW
	6cYtJVsEdmt7lhFJ0GewYIZMsvRhldAQYJPHApMXZBAPkVWESFp2xNin
X-Gm-Gg: AZFdTZd77S0/pezCLvMCviXIVbU+SAeOJ5SfaQIYMtX43B4qT0kbxf/SNxVaK6tt0Sp
	vdCDHXWwd5Aj7ryZpkroBrdG/fbjvPfWtAKEr+ZEQAkMjwoexulSKFeJz38lgl/BMU+1HCVFZzn
	zIWNSsZug9MWVUVS23ddaumIjsienN7FHSIuaqANg1u/41N/DRBtA5s4pTM/KVS6/TFf42kJOJ+
	vcE5bK08+T9J/79TRuDLbQREjDozSyYJuIPwJJaYExIKMnOVZkxP7xJ6LUiFeCZbpUJJHRFF9ae
	7y7fs/5L/ziDtkkRNvUDLPjm0ysmFi5UWPuoqhc8FbLDxT5k3IdG733xl2uEt7/wSb3W+DrHD1E
	y12/dKpTRyyE+D6SrKRxYlbYrCVLRdmVIqvGMtyaxGMpSnhsZbj4JgIt/O7XG6q2jHvxmzdYotX
	XxBlK3UuYLtfgfsDMFoVeIzZigeD1zp1B7OEX39dSJji+wD7f0extHqDGVClC3NEBSAR5SptiuF
	ZUoXSRaHY+vRCyDx7tUm3zOqwVQ1JbPzICzFrfOHJUp+uSikXVXN6QkE+o+K+gnUsaYYx8RZq1k
	a2yasxE+SESh5dgG1UE9hmd1xpKN2Zo8z3O4nnvsoTcHtw==
X-Received: by 2002:a05:7300:434b:b0:386:b494:864e with SMTP id 5a478bee46e88-38b277e6304mr36867201eec.15.1798624517039;
        Wed, 30 Dec 2026 01:55:17 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm68383119eec.11.2026.12.30.01.55.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:55:16 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 1/3] nfc: nci: cancel msg_rx_work and purge queues on  HCI teardown
Date: Wed, 30 Dec 2026 16:55:10 +0700
Message-Id: <20261230095510.195881-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179856999764.2435140.15593998066686844261@kernel.org>
References: <20261227134418.612271-1-congnt264@gmail.com> <179856999764.2435140.15593998066686844261@kernel.org>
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

Hi,

Thanks for the review. The data_timer / tx_q teardown gap in 1/3, the
additional early error exits in nci_hci_data_received_cb() in 2/3, and
the hci_uart_write_work() / error-handling points in 3/3 are legitimate
findings. I will wait for any additional reviewer feedback and address
them in v2.

Thanks,
Cong

pw-bot: cr
