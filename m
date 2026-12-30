Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624462;
	b=0FXE+y5TPxXc4JdenDaXb4SmmhhRz9L1WwjDZ0LZGtbZ+8QDxxow1s+ijMMQwJQKgBTi
	 X/sdivLl4k+eYfwmerYORdhsXJM0yV6xisamus/doP5QkBzg4Sg7cHDZC2mNh2uCcefWw
	 VikAkbm8Jjqxy/ywV9cHXQ33HXbxzXGdYGx+iYkuc0ZjjGtCmd/fuTS9vDWoJ5Os1XYFo
	 ED+K4XrdSRtwk3PjqgVkay+k6z+i4+VPCJ5+f6ohX349KkSJWYA8qdePVcBA2Kj8RlMd9
	 ngUhPdGSxdCgfK8wbMuobyEV7UNyiLvA86OYgwl8vPaBSE604Cp83engriGogzIbsdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ht9IEssjD/wMi5Ug/oLbThQUnUDiSHskbcBbKaIHmG0=;
	b=k5tphAXVv243eB5TzP6CWuWUVhBzctpjfvJiikE+0DkU0rhU3PlJYGIGdGq0qr4lOy0P
	 5qd2Q2Z7rrKPxsLxrZIOB8U+XVoFLNg2G99Q7vZL0MhTIzr89O4a9p9F4uO1jZbbYw8Tc
	 1orB2WXgCOL4WLfSvApdguhkRzB7jXRUQV4KSUT5jMCJcGHhm/9W7IxdQ3BSkMTCwR6fg
	 jCRPYqfKJA1EvQfH/M4fOCU3d1yiSJ2dHqFvPXkVoGI0WyhVVXMKQZeSxJIssiXIYYY4p
	 h/ivDqn0i82HYs2fRZQee6PV1S0xrV60CsmEiewjwTzjmw1vsStbsyVwdsrdivrsypw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wN7GpjcE;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1B9606A682
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C1B9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wN7GpjcE
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38d03109f4cso2762417eec.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 01:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624462; x=1799229262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ht9IEssjD/wMi5Ug/oLbThQUnUDiSHskbcBbKaIHmG0=;
        b=wN7GpjcEbwuz+odcBRPlb+0Bar+wbxSmD1JBjw1GBJtupHxIecBuMZPVNEdfbxYaCt
         IKDKB1ioUQrqNs8czdQiErt65IKSE9pW24Vy2QUYgIfJT2I1E8bkJ+dkJRnwXjU0s6cK
         Kh007xovVzmrQKGGWm9y2rUlzwDcod4tWndMT+jowm0oQIOnZC0sw/TMkpGYlOB6DAbE
         P2wBknZSKs6IMPrI9JpgEhjyvDheM09Iv0TpgkTpu94nqnmRBRX9UZx9++1o4uyTcAkF
         pAopmP8W7vdepi7Cz+kr3GOiiZ/hYAhKoeNbUbCWKV+TSeA60VBtnMBfMsCT+zxGqg8L
         s/ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624462; x=1799229262;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ht9IEssjD/wMi5Ug/oLbThQUnUDiSHskbcBbKaIHmG0=;
        b=gncEmX3gDOnoc3KFcY97yVzXxuc4zKyaPxFJb7Vs0/UcKLtiUHViCO1uFIncbtzHQY
         uUTzmAYJcVstCGHmVGkJD45yQKQAyzHiYs+t/fSrY7GQKt/yHiyv8YwcBwynwEeWxdH9
         Cbvxg3ixUAqITANe3S7zrSM/6YzLGGryRI5NICUre6SBdkjQ6t8D4PV5qZ98FEp/ETXx
         70mapWMK4hO90M8wr3iK7sD8Zy459n8o5B6yAGSnMcqvZUy8MOf8oGapXrmyM2dtNZkL
         qoz/R4aS6XziYNgrbeiW4ihTck1iO6VOGueBJinfYEvAFLY8oW+nPBrq060TFszWBOD9
         MyEg==
X-Forwarded-Encrypted: i=1; AL+hErFNx8NAqgaSUMp+qM0R35PRCUcOLLPiXYBAnqxHtjUb+BNSIr2VU3flI2rI694HL9iyGSRKRNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+OyAGcjxcJzcdA+d+pLvLnKr1+i5fjO1f/zKbSQ8tieCSTU5R
	Q4Jn5hsSC+ImfBPbKDK93cAHj8txjt/ovhHsTwy9fz8hQPYOOa3hxrq5
X-Gm-Gg: AZFdTZfsAFHePJRIKXZtNitn/JuDZlueYCakv3OBYm3eT9bOb3v6Fhi4alJSkUreEZP
	U5erDN+EbkWxopwPmX8pTHooc4/vkwoE5gcMFqMVRn74UrFqn2OrC4oS57mU4WJNp9+zPHDMzpa
	F9OBkX9UnjtrNZxu7Yl7yKb1eNpApwOh6qJeChkJ+09TkklF7e5FwhUiD5zHUEGSWF5AYWBRk3U
	mm4OnKYOQpi2MOxR+rnvQc3Ner1xq5eYk2vXo+X82GGgLTeW6y3X4EIDPqwrmEQPuwycpk7SLO6
	6HJCZcEgg8CQRHP0Rv8yKhCMskDDM24Ok1kItksCMOi2kgb5ZXjKItbKDsAc4IcdxXEyMaAmU11
	URxY9a6zXrvDjoWMHphlgkq1Lc++Hj7fXDgpExVFtmL3aJbE5M8zWIDih45wWrMiZL4Ovl7zFam
	5na6+nRLzWKGysXoSYtaHiR2/fBVSYOxl87qOcy7ZndhX3cEQ3L27modC9Zifckm/6pLHZQUyye
	U8sULVYSx4L+Ku9/dirj+6RbSwH1HK4LlSCoDk882JXwq4rPE6Axizn6LSTBSZ+3/17bU9DVQcY
	DjIx2k/z3d64twqUKM811Z6UcTdfBS45w5tjNR6DgYYBxg==
X-Received: by 2002:a05:7300:2207:b0:38a:b255:3ca6 with SMTP id 5a478bee46e88-38b18205e59mr39623530eec.10.1798624461580;
        Wed, 30 Dec 2026 01:54:21 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm59839432eec.20.2026.12.30.01.54.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:54:21 -0800 (PST)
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
Subject: Re: [PATCH net 1/2] nfc: nci: validate payload length in core  response handlers
Date: Wed, 30 Dec 2026 16:54:14 +0700
Message-Id: <20261230095414.195095-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179859026847.2435140.3572804867177510136@kernel.org>
References: <20261227082229.4072512-1-congnt264@gmail.com> <179859026847.2435140.3572804867177510136@kernel.org>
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

Thanks for the review. The untrimmed plen validation in 1/2, the
!conn_info handling in nci_hci_resp_received() for 2/2, and the Fixes
tag (15d4a8da0e44) are legitimate findings. I will wait for any
additional reviewer feedback and address them in v2.

Thanks,
Cong

pw-bot: cr
