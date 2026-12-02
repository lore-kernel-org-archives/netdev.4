Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199182;
	b=z/EKGDTCnDvTUtUUeqcYk/dGmLsZJtb69wPu4cnEf0WH5ztxgfLk+bQJArT7SrxXZOg1
	 mTMEcbNO6YPTtHIEIebrTbZ+BMr83Y2d0u/2JnvVTjcH7WNxWt0nN+DMcXOiPazynNbIP
	 QNxoVWbhGnyXXY+bz+C7XH9hGawCq04A8UApg0c+Y0lmzUk6Mg7L2bAR90y4v6qvVFGsp
	 fY61xACt0Tuq1kEeDeksC5pYPkqEFTpn+lP80+y9GSI+c/l1A4zEz+eBocRMn6vsgAmeB
	 dW8ucqxKTU+6o980U1ZASkj3kKXMvDQvGgKq8zoqVS2q2A1Qq92QN4b6ewAEpMmd4JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199182;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=T3zcfthKpneTEvt04zJUsTUmposb91wViaitJjkNZBo=;
	b=vBjZwG99pBHggkP0f5xIA8WJGY/6wSElKtDm2xRCEQXuMjCg1WymVClJKqmgujJiLR9f
	 jv2+AAOR3mcR+mI3rQCSkSLFbRXD0JfnCpkz2aQcFDzxybY08YZynnV1fYhq8ohuVBVTd
	 vSqioHbbD4lYkAtCy/OD0lMkuAPem0XU4cd3LjWaWjljqy0QYKq45jfhzHPYfiy+kfiIw
	 zczO60iG1cNA3iHxouT7kj6zg1B50qieqyJbDjDoIABHBzhh/IBiN8GejDWcD1O0I7CAF
	 cfKLvDvBmOKgtKHBMBQlFMeH64cEZbNfnpSelFOGVkY6zTl5JWN0KPD1AtIhKfiQsFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Cjk4ZYjX;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D92A606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 08:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D92A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Cjk4ZYjX
Received: from LSSP.. (unknown [IPV6:2001:da8:7001:22:cd86:3a79:b31c:d6e0])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56cd9b82e;
	Wed, 2 Dec 2026 16:12:56 +0800 (GMT+08:00)
From: Guanxin Li <202635561@mail.sdu.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org
Subject: Re: [PATCH] octeontx2-af: Fix partial NPA health reporter cleanup
Date: Wed,  2 Dec 2026 16:12:53 +0800
Message-ID: <20261202081253.2765497-1-202635561@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa235d0584c03a1kunm9ffca9a85717e7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHR9PVhoaTx9NH0gaTx5JSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJS0tKQR8aQ0FMS0tKQUlJQRgfQ01BSBpMQkEZSEoYQR9NHk
	tZV1kWGg8SFR0UWUFZT0tIVUpLSUhOQ0NVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=Cjk4ZYjX6x6PlFvw6Tue5Id0GTNIBLbqSxkkQ1ZAzuxL2QQzZGm1E46yhm+6aQ7McIqcJ9cCEbvy/y5SjyR8T7zVUEv6xNgJ7qGTAdmVydaG7QHusTupcP0fxbvno+rrItDkj8LC6NsfM4g9g+POgj1nVmFfGWxjtIc9NLQvPeU=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=T3zcfthKpneTEvt04zJUsTUmposb91wViaitJjkNZBo=;
	h=date:mime-version:subject:message-id:from;

Hi,

The issue was found by the IMMI static analysis tool and confirmed
by manually reviewing the NPA health reporter initialization and
cleanup paths.

I did not reproduce the issue at runtime or test the patch on real
OcteonTX2 hardware.

Thanks,
Guanxin
