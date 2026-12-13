Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166292;
	b=hwDRlw8sSj9/YAJtcJ/rWS7oFK96eBxR8b1/lKPyyZc7Rj5EbFWP91GQsgWueu8m8fBQ
	 s1X+peSbiZk8Pnhdf5DGjHEefXM6bHlBQxfUg08uOSesYSIlrNu4YIn7iqH1ArUZ3lQzs
	 pceF2LDsErnE6AEfiZVm5CCKsYePNq5UBpBizFKzfJCgI3/IvpRx3XJVPqP3lRHg/2JG0
	 ewvoVqGn0s1m886CGZQz7mmitypw2YA5bWd4JJIE00LeXefpOiZiE2juBa+1hX/J5L+MD
	 8/rII539un68tkjR+qSxLBECFrYusSraDkV5p1PAotZc5Ptv3R/SyQNORzBLD8pDtIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166292;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i9aAuKx30M323awaDG0OH/yMZ0YDYDt8jobw0E4pR7M=;
	b=Mn6TKJprRM7kXJEpEZjUOdcZYfoM9nKcvhpTcOxGToawhON5g1yBID9GGwtzbYOKsmL4
	 LZUZZ/A6k69Rcc+RQswlqikkUzUUiEx7+0796C4sH5P8wN4PX0MWKspnn/7LBZodHhVP1
	 GZu2tzaIy/A4bvDkHMCvW6oJVx3RhnCAZWpWBvZ6EMzAX0J/saJRk73jLaIFKlb6Q2eiP
	 yvllcUdc1/BZup7USKKwzCNPexQ/NBeJjU81Ss2iYcNfz459+PguVFSjganLZxTJvftg+
	 kOmd0chVq4h9YcIWy9WFLpo28CouCjHHC9GlOh0Y6ltRlXue6nRvu1oXpCALQpgsdjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=gmMEeeDJ;
	arc=none smtp.remote-ip=203.205.221.164
Received: from out203-205-221-164.mail.qq.com (out203-205-221-164.mail.qq.com [203.205.221.164])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A127606A329
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 12:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A127606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=gmMEeeDJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797166287; bh=i9aAuKx30M323awaDG0OH/yMZ0YDYDt8jobw0E4pR7M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gmMEeeDJbh8aTDMJ3zfftalWEzScP7HcixhhOVcq8PuAZ0tzy4UGbgmoAlmaDR8jf
	 nbJ5aSBBCKNIL4kVxh17aKKbm3R/T/oWhkudZ5hrvfJruEf9NEi1XFIXt140B3vk31
	 jEmt03IIcGXysmC+EODZwcvOIw5lX73nrgp4EEho=
Received: from time-VMware-Virtual-Platform.localdomain ([121.231.158.254])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id CD835C10; Sun, 13 Dec 2026 20:51:24 +0800
X-QQ-mid: xmsmtpt1797166284tr2qvue45
Message-ID: <tencent_C3FF249AC31719EFE73545B78CC670C2B108@qq.com>
X-QQ-XMAILINFO: NcjEK/sT0KHjc3BQNC4vwiFV4st91WY0ytnIz3fR9lqXQYZdJWt9rjzhujp0CP
	 IqExI7VWMF0DAYFyd34CCyzpN8QQMquR5yhtcqvYHynh5W1MQUn1bYiYn6TqIqqbXy4RRXDFgmOE
	 hueUGKTNlKfQHnac/xHLFFU2QnbUwUTDzttms0ubmigJ0DTe9H3vcvBhuVRkf6++RddUzeq0pGQ6
	 8owWZpXmAB5qDVAISYXNLrQLL0gh0vKZvcOH1A3yCXck4ZVSfYXCOMON+JCtAIETc6WWgYb8NGpo
	 gJGMvgyFMRQs72h1jEqLmQO3/yi29FtS6siCmuVbsdqgnMr0dlv4FWjuSfSt/GOVchfGSqf12DfA
	 5ZSUr/mlgM4TRrv48crDy3wpakMgV3rjsozoP1PmX6ZJFCl4xuoWAPVng3YK5XyEcHBezhO1W6nD
	 AellJH+PV3sYVtUX7KCsb2FURQ8wT53DcSBeVPDBel5dnctEkXxuOLMOFL9A9KJEBo1RJ/IZnhfS
	 tthmwldxHBL5c0cOUrcE4AAoGZYJg/pRbmFkVvz0QF+ab7eD9LT9xVBhabX23pL8Tq18NZ2RpZeC
	 qMy0Kq6DAywHjQ9lD9UlLw+zq1yg9tGng2x2yaA9+akr/LoKrPJLA8W4yaHt8kE36bWwJOPhadJf
	 2bfcKSP5NZshb8BqpXtSOm1/FSJT+sqRhaAe4Qsc0jsjumyzvOf/alWEdupMr6E2tNbeOKRDt6Qs
	 we2kC/G4x8YdnBhpQUOYqitU0aazT6Osb7uoHf3NXkCTy1RN2yM3pUAioAuLoh+DMAZUNsy7Yz4z
	 pa17YpQUHiC5epWI5WyfJU6ovr5WmaSwLA12GMrIFeEOM+af2nXk4cc/EVDPbqHu4e45qEmACpoY
	 dU8xgMFA0sCtPtI9JwQqNQb5A/PrhBTqm92LCGCSAp+AgORUi6qFzHH1rqSSy6WO3kfmFjThcvLN
	 Dd+ib2BbFtQ88IHNr/6qvMyieLPgBaGblAW58FwFxpwSYTB5/LXWFaykuvYclEJu33+JQ9iOyXLC
	 oispK9qnH6Rjoz3yVfQn3LJoYZUVvbn334c/0jYNrjjK5ll3YQH+Kq3nugsSRCRCBJtebPJ3vzQO
	 OrsLH+72giE8xE66ArGAd4h97SI30pk4aJMIqCyDoofjlhInM=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Dai Wenjie <3596417740@qq.com>
To: netdev@vger.kernel.org
Cc: netdev-bot+sinfo@kernel.org,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S . Miller" <davem@davemloft.net>,
	bo cao <treebacker@foxmail.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Subject: Re: [PATCH net v3] ipv6: reject datagrams that leave no room past the fragment header
Date: Sun, 13 Dec 2026 20:51:23 +0800
X-OQ-MSGID: <20261213125123.3576-1-3596417740@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179716611739.3294.8071181531517597556@kernel.org>
References: <179716611739.3294.8071181531517597556@kernel.org>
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

how the issue was found: not in production, not syzbot. It came out of a
manual audit of __ip6_append_data() that started from CVE-2026-53362
(736b380e), with LLM assistance for the initial code reading; the
arithmetic, the reproducer and the fix were derived and verified by hand
on a real kernel.

Geometry: mtu - fragheaderlen in [8,15] makes maxfraglen collapse to
fragheaderlen and the clamp set datalen to zero. Reproduced on 6.12.96
with IPV6_MTU=1280, a 1232-byte routing header and one splice() with
SPLICE_F_MORE: hundreds of milliseconds of CPU and about 514 MB of
transient memory before -ENOBUFS; with the patch it returns -EMSGSIZE
in well under a millisecond.

Thanks,
Dai Wenjie

