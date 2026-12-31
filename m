Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726396;
	b=CbDySC4TFrifsuyZ+d7W8zQPQck2rpp6MQGFcr9vTlCmk3YgKG2C4KchojgZU6UKX6zb
	 0bNWH+eaxlLdrOZ+51bYMbgubyrx43k6Fq107oyZ7VVJEZFQzXDuZz0Y+g3sfOxR4DwtR
	 F6CjBuvimYfn7gSXY6Cnk7asBk4d6yzK9LKCROLSP1wEH504oRkjLdh6X+4fckiDB6Fyq
	 gcTbgGTQMu1ZnqrSO6M4etqD8VTcFnAGHMD4RgjqTCWocF8oxeSj4RyD6PmsNzczgjXjD
	 t/wv3/g2DROksmX0yEQHYeeHsFqtR0zIeY3U03kuTeo0pCmGzshOX6FXFph0dwiTccg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RhQmiV03scsLACDdAXqniYiTMTUOfEbbJukLf7oo7JE=;
	b=Q6CWDcukVRKiu4s+X1W8F2sOkm5UmjgFN3Ls0NGg67bhAlwI2XIoowJjMFzFpyxWZ6oK
	 mDFOhSF1jyqjbbZErDvOhD0XjXViDuaVHomM7oxiijD/bggmfedF8wnbgDKE3m9gXl3u+
	 h3jkWtZGkMCF3yoRDpiTI+rjPIlpbhnOC/ObGx4NHEeq5OQ/6esYij4f5tI+zNysrUZ/o
	 nLDXZg8g5G0MBmb7ZqEpoSxGXdTSKAthiQvHQURYCmdard1GpTxum9ZnVQwUIPZzWxzHj
	 2iNsHZ8Q2zlj4RPylhv5LI2R4AlcAcmkSQngq1CXsJpDoQZYT2q2mBRGUThpcbE6HZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZXLxG3E;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6CC606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 14:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD6CC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZXLxG3E
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso29069555e9.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 06:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798726394; x=1799331194; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RhQmiV03scsLACDdAXqniYiTMTUOfEbbJukLf7oo7JE=;
        b=UZXLxG3ESMWxfLVyCjp3UBwkAAweCNkVf3Lfa/SGiRNsjHsg1RPatgypyl1QFC4Amh
         KPr5hLMp4/fv/ahifpL/i7A5R6uBQoJHsIcXPEKXZiwTM1yoT0bIf3n+/2SACcleIqo1
         zY7uUwgt4fMyW8Nmj6H9SvdE/6rRJYIEgMGpzJ9VowfJtgGlWicGNkoI1mmNxQVPT2Mc
         lWKpit367Hb/5OCAzJv1CeAWRc49Yo+zio4/eq8C94gglzz6N6F/bN6PPmjpxMxiIL4f
         qqMx/FSQXp2+FjvYV7umRxpXMxDbDSu3SmFR5GKDmvQ+DIonYGTl1mg3auDjiglUIYk8
         +tnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798726394; x=1799331194;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RhQmiV03scsLACDdAXqniYiTMTUOfEbbJukLf7oo7JE=;
        b=DpoQxDVib28aUOLWEMk+IgV5+3sGipTjl68fM9OKm/8IaCqFDC0fkTrqoTIKL1doSE
         M3WcLZwD+fIQMArV1dTXk5fKMFCJM38W6NsUn1mYjgeIUOdN7OONen88Ws/eY2sesnwp
         ELNbWsykxwXD3w0A9fm1FkLo9bysf/DxpkTkE1C0y6keHhCjS7ogbw8S68oJN55BQYCV
         MfSZ93Eknm/VpsQCSEPY4VVvqdAxZG+9JOvcXMd+HKmOnKIKjrD9cbOYncBiX9JDGbfV
         Tvq6SpLJ48oMYBJqK5PovSzgPQOmIGA7XL2Y6Ni+E9GIjANEh/2GK/q6AfhlAjUVSTfe
         je0g==
X-Forwarded-Encrypted: i=1; AL+hErGq5NmV4HCOuqp9zxHZZMutfXX47cnVr4taKPBf8kiFNRJw/+rLqhV2Rc//J1yqH5h7gRGDTXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOoYiE1wGVxLcPJfzHfJT0BJgrFhLfFoEn5fqfJSYBiK+cy/Ki
	rQekGg6qgC9jbcMjrmQS5KLYw7KtoQ/zWGlpVZ95vkVJAceZ94dzFwC47+q4rT2mbTlHhw==
X-Gm-Gg: AZFdTZcWzSkVIih7ABWtPv/CIWHsbthfK/sWikce1+rvjppnjwZvawbNkF2YvdRXNXY
	zA/aVO7Q2+w5ocZH05TCYVHQRSB/LMEn5bCEwnqxGlkA7AOJ5fYWa9rYSKWCLmySCvsL7NzbszQ
	67ph51VUq646EGrAe75JHSy9KFfON28dAolaEAYXEgAbRSJCQqNZNZDFyJpH9Eqy4aULWQnXCOh
	kUmqWFFoC+sAuVwjhVbSd8lAvSHzkCtSQxT34Eb5xI7KKipOU0rCqMeNL6g1O2hRJ3OukfJZDgu
	6a+5CJ5+SWzgalLwCmt7NA353YEgS0C/4NbL23MXEODFqR0nziO6DufhM1BRLoZBitKAYrdoBDs
	An7BMnSAn/woFIzMeFpYEnayNSKDf62fFLZRS7iKvMrNy3cWGGWq0BgryeHHDnCMXvqjnpR1a2b
	EC6seJHX4OBigf39GBDYXDq0YwclfP6bRy/z3SMOGdf6XTn+dXAAZRSy4SI9krxJPKanoCCin9I
	Yiw05E9gTMWKkIAdEM6xwcmyDhmM24kM/gdMOhUy3zsR6VzTIEum7qIljjriSUAEnjpyOOVy37g
	mMe9f01P2gvB5T2hhHyfvooi2t96VJ3p
X-Received: by 2002:a05:600d:82e3:b0:4bd:d38b:41fa with SMTP id 5b1f17b1804b1-4bdd38b463dmr446211725e9.24.1798726393989;
        Thu, 31 Dec 2026 06:13:13 -0800 (PST)
Received: from metepc ([2a02:6ea0:da08:3030::14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm70405369f8f.42.2026.12.31.06.13.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:13:12 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Avinash Dayanand <avinash.dayanand@intel.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	Ashish Shah <ashish.n.shah@intel.com>
Subject: [PATCH iwl-net v2 0/3] i40e: validate queue requests from VFs
Date: Thu, 31 Dec 2026 17:10:05 +0300
Message-ID: <20261231141228.366722-2-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

An untrusted VF can make the PF touch queues that belong to other VSIs.
Patch 1 keeps a rejected ADq request from changing the VF state, patch 2
limits queue enable and disable requests to the queues the VF owns, and
patch 3 rejects a configuration with more queue pairs than the VF has.

The handlers still do not take a lock against a concurrent VF reset. That
is older than this series and also affects the LAN VSI, so it is not
addressed here.

Compile tested only, do not have the hardware.

Changes in v2:
- New patch 1, patch 2 reworked after the Sashiko review
v1: https://lore.kernel.org/netdev/20261229180318.585680-1-omermetekaya0@gmail.com/

  i40e: validate the whole ADq request before changing VF state
  i40e: only enable and disable queues owned by the VF
  i40e: check the number of queue pairs a VF configures

