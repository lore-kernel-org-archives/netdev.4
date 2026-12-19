Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722255;
	b=ONlcHTbJGqt0XcidNrxVlpqx/uxnkTOrZYakEGxKkW1G/T0fH5t3IpUCkC+IbCVOzYr2
	 Oek70rLs+YgDmHPxZ24/2BXqgwUzHo6HVuPu+WHH4tHXOvYBVa2LZdHs6O1a76FQornQJ
	 UypBBUqCfZb/WR1CmMDtLPymQmtukTpfXxBLXD4Zlf/6I//uo/s9HJ13xy22wKHoRpXph
	 woigNq+PIT71KDxMUtLH1q8sYaqhXFoigwFZYxQuRN6Ji195xYPOeqWeXZarEWfs9dTZX
	 yqR39OUGOhdFCCtn5rQCzDiGnYmH+sHV0QzKyPnQDr4647t5pCvWwPj2IMztXOCSbrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IVZbhAxX4f+8PCY1WlKK/jzDK/FeDyXWAcaQDicUAno=;
	b=y+C1S9nlsC3s0DcSL+t1N46TnhOBbhWRf0mOexUJH8lwt/eNv2B+3To27u4xyr2M+Gj4
	 xTbG7LhFAO9X9vZ2rGWfRtgt7K/5WDLcO+uN8JINaUiYKCisZGsA62GVGSTSWQeZ+p85j
	 g/klBTkrFI7CiEFDNkSa9BYF6ZPwlJx6OQwi/ywqSI7BszsmSLSzhCv4fHLaldeD0z/Zz
	 jeZ7AGo+9z8XBkxslRT3IeELjmIqms8ADXJQLWS/5WS+U5Z2iqUIa6XdxVew8Zx1s36/m
	 t4w+oCkNcART4J4vedcJe7c3zVHl+UzUA+p4gx5ATuRISVpiRv7JGDPc24+agwThGbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJIBRlrw;
	arc=none smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC54606A6AA
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 23:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AC54606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJIBRlrw
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-74ab99038afso2088934137.3
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 15:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797722254; x=1798327054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IVZbhAxX4f+8PCY1WlKK/jzDK/FeDyXWAcaQDicUAno=;
        b=aJIBRlrwfAI4MJvyWsU8lYQvAkb7x17Hs9WRwNn1CzDMJIJxUpjtu8lDSeVs40hFvW
         NJe+OYL/8gsFYtrNUzqfOjwpk3zUmxYSIl34hqyAdYlYoal0M+BvUYb5lGMPttrehnXW
         t8uvLqLKW5NwMOXr5fNaBpNK58Tx52e/klNOz6SkdvcxraeLCiFgVuvwj/5uEhPi5pJj
         X3I0vbELaGmsmj2byCoRlhk4LwasdTLxUGJ++QwDb0fgQtA2sAmRvzt2It1fCP6fUg8f
         aAxZUCR5Iie2PSP7HSfkvU/JxLxD4qQg9mtQbDFiF2Jl+jRCbhDkAbq3BXRWUKW0Xdny
         X3SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797722254; x=1798327054;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IVZbhAxX4f+8PCY1WlKK/jzDK/FeDyXWAcaQDicUAno=;
        b=WH1NImJZ0s4Y/jb+wIkJvXopW67qkJNF+z/PBEzMt8c++UswK0IkBfT/Se6ZA/6RA+
         weH2fB+iegnkmBQDerBHILpWj7UweVwmN1YYl5Pr1R1Udg90jVW00rJLogr2bBwYbCu6
         R0glh11uFwmQs25S5vFlK1jrQNg6DBLlCQ66wgLSaCLRgQGcWDGmfQfZVDys7RyKiNKM
         LV9cxXfVFZEmZMgWenJSRT5FSZhxhVk+0YixfE0BOhD7+llgDgMvRg3yAXOA7Ozvk2Le
         cYgznqvkeItqQLhutF8Fz9HN/ZmExoejbz58MfT3tj4Hcxhth4o4Fvx622QGyLaS4rfF
         aJNQ==
X-Forwarded-Encrypted: i=1; AL+hErGYuB4w278Vudan0Lur59WPEVKCg2Rs0zqFN6JNp3D/RqLYtz+2L4ZtIrk0ImS36PJ1F3mwf+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJJzIW4w6wW72mKc2cl9dj7H6ArOlObEARIMl9yWFpI5IfDNQd
	swEuWzYKLxtt3UWKYdbZ5IYQOz5i7AZHk6rpkr7YNodKIpUdcCr202HL
X-Gm-Gg: AZFdTZctZ46zsCg3BN+dTNw8eSt376lwwP1vWDWsrswhqaBtZSGq6gfKu7j9r5sxAaA
	zDED+VOWnUkg2IyFTsTrR2w8i3o7Yu0qPCK+QgElzUIE1PY2VF8rlBgG4cMu+xilO9R7ItXpwWP
	CXwCmuBmAuP6ZT9med0xUenyrqXlG0kVk85RFwAXvGcySRJcHCq1A5IFme/YVRdPfaJhMdWY5Ty
	yy/47p5XfNV4JeTUOjeeFHb0H1qczKBJY8Ngwm60p+sYJybB8ei8VkpbIVr4bUG2bcvyHU3rBtR
	WBtE1mznMCWlO/YZy3MwA+GnwdzVeQmwwYSZr/a3GZXm0HPHaC8x9bLeuH5lIltDDA4A/CJwALd
	DOb2R+peGuchj7nMonaJZOTLDWdTvCkIxo0fqaRLP8u0WAEUMs6G3Dl6E9mVzbprLZRmHZ81Z65
	1IcUp+cUztFhL5B2jXA4F1EbunSHBzDpp2uX15OPbBnaImJ1/W5VS/6uMrL0itS0Po7GZiIjYNA
	b3oWZU54YQ2ZBXSK2rOzmEfbchY8aDKG+GPuUwso72lEHgQYk4NGcAEVDWrvHjhRO/1RvM94zwi
	WX/CPCHHoXIyyz+uuLS+nP8Iy6djOPpZwTQ9YdgwuB5TaCLliTmeYiB78P3JG/NjUNhZc9ucSL/
	9thlbZe0oX4gppn6Glo371M3ZQH6gKWZPC5XsY1MJf06WZwaTCwFHb06ROC8mvPCpfD4w17xaMo
	VbAvTeyiVc7dhW0Y3zFA4FJgS3
X-Received: by 2002:a05:6102:b10:b0:7db:1c02:a26c with SMTP id ada2fe7eead31-7dd901a3dbamr910138137.0.1797722254059;
        Sat, 19 Dec 2026 15:17:34 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a2c1sm815755137.2.2026.12.19.15.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 15:17:33 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: ioana.ciornei@nxp.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: Re: [PATCH] net: dpaa2-switch: fix error-path port cleanup and NAPI deletion in dpaa2_switch_probe()
Date: Sat, 19 Dec 2026 23:17:16 +0000
Message-ID: <20261219231716.32729-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179772118766.382735.4595126804450160223@kernel.org>
References: <179772118766.382735.4595126804450160223@kernel.org>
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

This issue was found via static analysis followed by manual code inspection.
It has not been triggered at runtime (theoretical based on code review).
The change was compile-tested only and has not been tested on real hardware.

Thanks,
David
