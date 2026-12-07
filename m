Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633967;
	b=QUT5tGe9MkufqVpBk3EOX6LFTcwdfzg5yRC64TTAR2eGxdKuBwSMFVkLe/MlDtFUGF2E
	 OI45zUUEKJ8KSwxeMDtKw0B/5k5SY/Fq0RrEf6KryQiMu9o5IxmtbM1qzDLY2C4GSqENE
	 T7g+ad9vj2FWHjHy84WdLHlBvwBksEKX3FJNsyIIq9LEevei9QRhiEin77zb4KGxNrsaI
	 /2saqAYmS+e6KtbTjtIqblLUvE8UBEWpy21k5hKxjLZpDKj3bUAdVOTI6DARSbL7iJMri
	 EmNAuDY7RiPMnAJH+DkN+u3LJfqU6MwAUupTEMDb04uuomZ4p3g2hiycZusXGinfT6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633967;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cP5moJBwIXrbaDS0L2XzLzNUr3ZUh00GBPKhpijQ5ls=;
	b=kLDm5ADGJHe3UxR9i8Dd/fcOoFp20s120a0mZrqMHnEq5uAiiCR9B2W31w6u67mgJSCb
	 g/+LThtlvdrhHEFwBxpQHVtK+py3B7ZUEdHGQ77mRos+CpbMSJZ9WqetU9BJK3BO6dv57
	 7/vb1WGchsm5utAaz6IkSkiW9JpD1Sg/Nh8abEfmHRSCIlR0Jl935wNNsi52YEI1iqBOl
	 KxsbjN2mNfIB9o7xNLr5Nqw9AhuW/yfKwU12C43oMnWMOvYU/Cd2OwCDavHqpgU1Fuof4
	 2SfHSVwq0sSTCUBePpQyeZv0QbZtM4qnr9DB5UD7vgGaAIV6wLyANKyHLYEyOkIyYBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=A3KGoLvy;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1403606A683
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 08:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1403606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=A3KGoLvy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=A3KGoLvy30d+3ZmtZe53+sJU3/6KVL7nlpo1AdKBHRnmyp22tbVQ9eI8op+jieW4YYmNYmtZBFNBi
	 lmsIM74PMmow1Rpl7xWTW4Jr6bGTfqfn7ykXvEOZ60RY2MDV0hYNd7TtnATQfnpMCS/YYRoi3JkEUV
	 9L7vrBVuD+B+bCGw=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b16756860b-5b6d3;
	Mon, 07 Dec 2026 16:59:21 +0800 (CST)
X-RM-TRANSID:2ee46b16756860b-5b6d3
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.112.32.189])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b1675687de-f4237;
	Mon, 07 Dec 2026 16:59:21 +0800 (CST)
X-RM-TRANSID:2ee76b1675687de-f4237
From: guohongyu <guohongyu@cmss.chinamobile.com>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org,
	xuanzhuo@linux.alibaba.com,
	guwen@linux.alibaba.com,
	lulie@linux.alibaba.com,
	13057616121@163.com
Subject: Re: [PATCH v2] eea: do not credit TX completions without a matching descriptor
Date: Mon,  7 Dec 2026 16:51:58 +0800
Message-ID: <20261207085158.366882-1-guohongyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179661371923.3307.75502293691813201@kernel.org>
References: <20261204062855.344139-1-guohongyu@cmss.chinamobile.com> <179636657003.3305.15898421567218826693@kernel.org> <20261207030832.363137-1-guohongyu@cmss.chinamobile.com> <179661371923.3307.75502293691813201@kernel.org>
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

Answers to the questions:

The issue was found by manual code inspection of the eea driver
(commit aef5055e9764, new in v7.2). I was auditing the TX completion
path against the RX path and noticed the asymmetry: eea_rx_desc_to_ctx()
verifies the meta state (ctx->meta->in_use) before accepting a
completion, while eea_clean_tx() acks every completion it reads,
including one whose id maps to no in-flight descriptor.

The issue was not triggered at runtime. It needs a device to emit a
TX completion that maps to no in-flight descriptor, which I have no
way to produce. The impact statement in the commit message follows
from reading the code: the phantom credit grows num_free past the
free descriptors, the queue never stops, and the next
eea_tx_meta_get() returns NULL, which __eea_tx_desc_fill()
dereferences.

The change was not tested on real hardware. I have no EEA adapter.
The code compiles and there is no behavior change on the happy path
where every completion maps to an in-flight descriptor. Testing on
real EEA hardware would be appreciated.

These answers are the same as for v1, where the same questions were
asked (<20261204071314.345908-1-guohongyu@cmss.chinamobile.com>).

Best regards,
Hongyu Guo


