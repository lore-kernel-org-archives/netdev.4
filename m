Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567541;
	b=vwLk9UfVgC+nPPhFVznFQoG6vGW7HxiQjJ8ZQEHhqEeyv8hg/lBsYthJHrtvQEzyJ3vO
	 U2pZoO7y2gcF7Gjx4qZyew5k5i+Q0YM+mK83I+jhqr0bnH5v2S5JdUAAPU8HyVGhII6we
	 Gf70jk1i0BTEIm2rcZASN4XmZfrPiqUwg2j7tk3lSeSRV68km5Nf2rML/5LR5WUlw83QH
	 TDrCdcOdwg/Wb05wOFuYJYJ6AwmeeTPBXzKEiV/6bDk5sZPnUE6Pso9sN36zEmU1YwFAX
	 pEKkFY8nKt3c+CzXoHMTQO8j8IYdHH+d5AxXrdTggM0Uw+jmA7zKoLpXBoik926+CVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wYIfct4PbBK6+f6VPHR2LjSUojQo7E3T3OeoBcgQGj0=;
	b=NPZh6B6355E24SBMx82CbsODObTzY2lWm3Pcha2ounA2KjJD4M7jwwL4L7g+NKvXCLg0
	 rBqMep0PcvXMBvkVqZQKo/eI6KoD7Z1pYFzcmCjjboeNhlTQCyRRzVh7qKA9+erpa4tm5
	 nsP4teCDKhd26fVQOFamdPJU9m/D0Mos149a3OrNQr1mWPWsCBDEK5+IeFaJayEFHEWlS
	 +rpVddWJ2BV68hnyVVeROek3/Fq5hDDEGs/PR7/PLjmUzMUMZ/sDtM7zAu9MkY6CO4MDp
	 PqT2qHTv9fMIV/MzEZZRyOUTd2gEmZeiG3nDa844UFcW3A+eDyg4dbDoFLnTw6jzImA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TU6Ie1S4;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDEBF606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 18:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDEBF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TU6Ie1S4
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so3664450f8f.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 10:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798567539; x=1799172339; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wYIfct4PbBK6+f6VPHR2LjSUojQo7E3T3OeoBcgQGj0=;
        b=TU6Ie1S4IH9c9fotDC7SzG0GFswoomfhLx6Pgl26M1p2YBx09U9O/hWspwWNEVahOj
         ZYeGzrYqhLZcLtoSdDU5QRl2s6gZ7lDwDtQ5tD2lr+y+EkyjRxfMTJ9q1DxhAKec7feX
         uGF4Ic5NIgm9swG2MMp2zWRSIMbXWAJoulujSlSaawVQaal9fp+X3OzdOGnCgoFjhhR8
         MJYB8OFnv7K2lXMDoRTdErL+3URJZTiCcdvXDqh2mrTnmSLNIOc5AlZal8R8mwo2C1n5
         Xarx74AOyKL0s3evWbKBMHPAJkkVxkszsZxNbKvSekUPpyJSiWygU0OGpvxkz1zBZhh1
         eJtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798567539; x=1799172339;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wYIfct4PbBK6+f6VPHR2LjSUojQo7E3T3OeoBcgQGj0=;
        b=RvYbiZ/oqSnAqwW/QpIyAYZuVXvyuA0Kadlk3Xs1hVykJE22Gm51l6dPsBYTuOTlFZ
         cML0PdvFE7aHnNdW3XeuwDy/x7jqMzG+4YRXDgceUtSbQamjfgxbZ9Htj5vMFydcFgk4
         orPElI+JRzsJ62PbZ1t6dc1kLZNpBi3r+QG2SzgJp8qiZ/HItzfoGyt20Yg6A7uD4uWD
         sTXZSk3ykUwjUotPBnDfWEJHTEh+WrzVuQrpNYa/SHI/AqYZFYecMvzPphnCjjmPCEj+
         g6fg0TkvIGoVxXOOmWCm663J4NoDUfbgvLCB2H99o/GE9mudCRdyQDu3rj3f8H/0jmQc
         iTew==
X-Forwarded-Encrypted: i=1; AL+hErG9FLSXywG/4RJQY9O0cV1pZ7QMwV1MW2rl9JGN2Lxco8piAEDKzGS67yKv00+gU40baiQ4wJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+X/SCXM6jhmmE9cf5DlA4zmKOriCUIb8tKru7lhZJNlCBxnGs
	Cpqi7ovhqAD97lo+Fcim85/O4+/gpAB4dwhnLWQqQA4PHLjNWLCiEmCX
X-Gm-Gg: AZFdTZej0m4TPBF8yxScH7XnCXc3CuapUelUL8cm1DNCApH5qLjb5F2Mp/+k5vf24se
	WibL9OjdpsYIZ9maQvL9fO6C+LhNxziRH8qPsgHW9cKkkKnOPNUwMSaf8gQBkA9mFywJ5deWdZb
	AHrOTnnzFWdt3+oqnq2KkD+pGmxV2rZ8dtCj1LCTza3s0g5vUc5m4PEZr6okDklU311GlgReWwI
	SjL02KbYh02mikutiT0Vfuyk4x9UZ1sHyfRTENUrIaLDdtcXlx4Sq1q2mSeU4HmK3VdK28h0ES/
	jp4EPa9lf7iQlgkZWne5pFafbBjOiQFNJ6v7jPz/rnJopHodMMw+cohxQbKLI6QWsJ792MGHpza
	JVAt5e368KX0j7CoPMMfmMEf3LaeZso3DYi0bq0IMtEGiYtU9wC1uww9DQLafz83MQd2JGmHdde
	KRo7sKi2T8tvv447YQyoDwilAndFGjL5iTpSpzIFzkBJVRV90jrhsYkJFNXi2LHbxCLllbmTZrb
	2QCZYMYDvpBAMCzeVBm8ZA+dGqmW6YuARICEsVIiMu/08RBt32CV9KWhOG1W5cCxae09RWNW5RL
	c5kIxoD/XlviAqYIKZuZqxdFvNA2P3n7wQpzfur9ZJ+IVREZ
X-Received: by 2002:a05:600c:3b8b:b0:4bd:be32:98b2 with SMTP id 5b1f17b1804b1-4bdcf891323mr355895285e9.9.1798567539146;
        Tue, 29 Dec 2026 10:05:39 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm815619485e9.4.2026.12.29.10.05.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:05:38 -0800 (PST)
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
	Harshitha Ramamurthy <harshitha.ramamurthy@intel.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	Ashish Shah <ashish.n.shah@intel.com>
Subject: [PATCH iwl-net 0/2] i40e: validate queue requests from VFs
Date: Tue, 29 Dec 2026 20:58:23 +0300
Message-ID: <20261229180318.585680-2-omermetekaya0@gmail.com>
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

An untrusted VF can make the PF touch queues that belong to other VFs.
Patch 1 limits queue enable and disable requests to the queues the VF
owns. Patch 2 rejects a configuration with more queue pairs than the VF
was given, which can happen with duplicate queue IDs.

Compile tested only, I do not have the hardware. Testing with two VFs, and
with ADq enabled, would be much appreciated.

  i40e: only enable and disable queues owned by the VF
  i40e: check the number of queue pairs a VF configures

