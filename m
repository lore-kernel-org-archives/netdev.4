Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696205;
	b=Mj8QlMkOQJmvEiv8jjfBkLoUuyY1gjuvB67U/i4k/L0dg1shFuRdiceFsSRpsflG4X8L
	 F5VtbWBQlqO4mvnyXXZlS4XV6lPRer4XE3HsixRzCjE/bYyiDWPFl7TzSpFzG3QsksO6E
	 tyWbnFz54KDg+ZxXUnQFVgxUpX5szxFQUocLnG5z2turjeOKo+5UIs4Yd/EyHad1hUtbh
	 RWS1y3XDEygTINh9tbB5+K3Ujw/qAk30rcWaBCUmJiA6vQJviRAqHWb91p/+jInQcUFv6
	 OctABb9zDJyGatnuCMDw+O0pQY10i+CJ0YdJgyiE5tB5itk3KFUArcnNOmflY9RxEiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n32yEaVxbfCXDj1mV9Hyrm3JwSH9SQbrw1EpaS31HN0=;
	b=zrzG9d8JUnODoylxBgSN4bYkTday3d4bk7N6/YINhyaIALpdeFdgWevCgdy9jG3vNE4G
	 uVA3znm2esyGE5eNL3bBDRW8pVQOh2uOfMltV19KgmjuewINAzpLQa3uTesKOFn18cdfr
	 Ye6c8PrEI1oSX199vAbCNy+vn5PFooY8Rt2/VENlQpxqvPo1K5mr3ipPXN2k2rI7gaBl3
	 y7515iS4cBpThdZ2EQLSUNJt7lkLuxWV97lpAH6eTomofAAhDnLziNKOKPzj3Rrobf1IX
	 3QhhqPggra60C6VDMlfN6h6dcye2aUSM4st8tS/kOMh5CbTivZSOeOGU6NEFk/ZZf7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WoGH9vht;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5E0606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F5E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WoGH9vht
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so2676337a91.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 18:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796696204; x=1797301004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n32yEaVxbfCXDj1mV9Hyrm3JwSH9SQbrw1EpaS31HN0=;
        b=WoGH9vhtfYsJDdj76SqGMaNK72AvaDcz5lSlkxKfCyJXnpChv9au1gnc+6wYcaD9aq
         LirgfQSadQf7ygGLr6dAgaWF1C9A+9nxAaimvvmefEVzYVbA95q6ieY6UKLCZ1tqMDDi
         suBkerq6/3YVrr55GCwaVwV5w4kWYp9JcMcGbqixM8TVHhQt0QZc3+LlfGKTziTlTL+B
         mUCP34DlTkRXLxuuWybbPn8pv4BwFHflTz77gxPOyAB8Y+Bx1gbIrQNfwx1DqswYrCUb
         mljG6zpCgd3Ho+4Scb/Ziw0zWroBvckltW6ThzL4NVEbzBPJJje26Jc4P17ZaIuROZgM
         +8gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696204; x=1797301004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n32yEaVxbfCXDj1mV9Hyrm3JwSH9SQbrw1EpaS31HN0=;
        b=Luy0CcJdVdMdjdHQE9wzlrA4z9JSG4Hxe5z5leSIx/0u4Se3KIrsLOLFEzFLKu4NB3
         Euj9B3Tx205q/Pb6hqcwKYtCUx2aK2ggWfPNn15uYX3OZZw0uNFIoyS9lxuhc8gueb23
         0sjWO8rqxCfAoscIZiLciFBHAYBlISjOr47yOSUzr3ISXgriJjs2sxK0PdRYqboMAohD
         MM/9CQ11n0YP0PAGaOfkausI/PduCZZWYZwQktTFIzlgQJjEDZejJfoRKejqRH3XkV4i
         igKY/WA2h0PPFz6dFIaMcckekhhHDAmK+My6m/FcBzznwHfVAFocdCpB8o5d+7JuOiK6
         c2mw==
X-Forwarded-Encrypted: i=1; AL+hErGOSnT7VFNElXecKZDzNFp5x4NfHRrYX21unYsf08gJk4JH9r4n/YcFZz2Gx/PEtmz5QS+zOvA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9kMu5ZsWxRdztEmOB+v2Raxs6Zc6fcBrIlDH61UurdePb+ikl
	BnJBlvAO9iRggkEKPuvFUiSFPEjJhwb/a37qtVUyWTVgWYJyWdUnOg66JGhahAjlEhI=
X-Gm-Gg: AZFdTZfKZ66/Wehn5hpt7iIxACDXeTrKSmhZf+zo/0hHQ8N5YRR/oG7UX4rg6OV4OAW
	61QipzVL5NhVoIZ4OvwW1uSGog0fitO0+44iA8vEjojS8eGB7i5pjLWcIrhtgurBJU9pYcT5tCR
	75TJ7002u0SBd9j+WOGDVBZL4wjeJRlBuWTdrjWSluzKjFv7ChnVJhmg6Xayp84xrHrYblveaEc
	vNsnHCWx5Z3//HrCibWAx9+gO4vObM8r8JQlS53QyFa5KZlMDLP9599tLz1vWbvu/zt0h2VOJGN
	PHK4IFO1qZK6szf/Gll+Xq2EbN+1s5bwz50i3JGvDthMBy+mGTP9kPyQb9hL6sUHVEVhMuRcggt
	s2vYDrrBkJYhnPI2I0YxXSEYMJWIKaEtXIY1+HEL895ODr3tiaxiA8LZWTxAgD3RGut2IpuNh72
	HUvO009AXJOgPBehPkUQ61Uq5purDZhejnSCChNJMp5VqYvqxGUuNjK7aNSX7HYt85eQhD/vrNS
	V10mbCT+gitsc6SpQYfm/ju2w11KLmCesT1PQF9Sru3sBX3TaiHD9RcKkJl/PE8ZfawoF0YRQmC
	u2O40Ug1+kHx+eDdRMNkACB0DlD09qf9JBOg
X-Received: by 2002:a17:90b:2ccb:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b5e06a49femr12580918a91.53.1796696204500;
        Mon, 07 Dec 2026 18:16:44 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7e66sm1594408a91.11.2026.12.07.18.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:16:44 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] igc: clear tx_buffer_info on setup failure and check ring setup errors
Date: Tue,  8 Dec 2026 10:16:33 +0800
Message-ID: <20261208021633.4121609-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179652711699.3307.16411516795629618133@kernel.org>
References: <20261206031215.2280320-1-0xbeac@gmail.com> <179652711699.3307.16411516795629618133@kernel.org>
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

This issue was found by static analysis and manual code review of the
ring setup and error-unwind paths in igc_setup_tx_resources(),
igc_setup_rx_resources(), and igc_request_irq().

It has not been tested on physical Intel I225/I226 NIC hardware. The
patch was compile-tested with W=1 on x86_64 (0 warnings) and verified on
v7.4-rc5 in an x86_64 QEMU guest with CONFIG_KASAN=y by exercising
dma_alloc_coherent() failures on Tx and Rx rings followed by
igc_free_tx_resources() and igc_free_rx_resources().

Regards,
Yuansheng
