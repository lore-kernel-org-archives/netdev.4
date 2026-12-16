Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390527;
	b=rNXp7go59+sOU273Z334TkciC6GXOdMeDdYyWoTeSEyCh87FBOmHoUruYrlw41GKlskf
	 o4av3LedxEO9IQABts2SayZvEWQ88p//s5x8A4nsh1Hh6ATzNPflngF2AhCqtRlBttumk
	 yu0NNpk33M+NbJbXV7/GYbcM9lCBxmACaXI+DyaDIwVQzA6mY8WOHBPRcT3m2Fe2RK/KL
	 1aVXCCUettHGVzPjPeb/upBbxBP2ch7IDJkrbQDWPrgWyFJvss7Rwm/A6b7EEaNUB8sVb
	 I1BE1y681tRNbkS5zjtDnmb8k/1x2CowalPTy0dQCGttA5/T4wQ5WtvIEMXtmPzSGyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390527;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+pIlRUTmGZU9cQcWzIzksld7TNIijhViCDYiABeORks=;
	b=E+hWHwvxJTfyAgK/0QT4AJrbG+fWM1aRZqriuU5Et0yIH1Wkc3irYyhO210nmv7UsQMk
	 PJ3WpLXPA2fPYqsJ7NPAdTQoaayX1FHHzBvmwcb22HNJV5ZbhMqw7gfeIBcCOY27O0yaw
	 wxLxYrvL4RzLHH04KApOo1eMhHPi8yzNvefsFHQTwCAofbllSTq4tkHRUEDHOLHsWRmvs
	 ts4z0sYLpVdJ88sP/sPK9BEjud7mhLvJDnGu7X45WT7NzEjwlptQ/IrBSAAS75Yx38Cwu
	 J8Ogge3UBHsrXsEsb6bcUi/M25+qhtC+NWkUe5ftygBlbIBVCjNwsX+IDdmHf1XqGzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=qXooo7EK;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45B5B606A690
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B5B606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=qXooo7EK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=qXooo7EKRnVOk2x8+CeYhesN6e5+vsu3yc5gs/UeX/HrIg8SDtwHoDfll5GAmjHa/unlP+O0s/IJN
	 uNq5CYcYuK6kYiSQBIKPIla5RdO+xHaXVnc1X3nQfR7mW13LNxUibWmLrvVO8hKonx7zH9aWe6eX8s
	 xstUCZvkd9OBKbMM=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b2200b6d15-ad55e;
	Wed, 16 Dec 2026 11:08:38 +0800 (CST)
X-RM-TRANSID:2ee86b2200b6d15-ad55e
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.112.32.189])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b2200b5892-76dbc;
	Wed, 16 Dec 2026 11:08:38 +0800 (CST)
X-RM-TRANSID:2ee96b2200b5892-76dbc
From: guohongyu <guohongyu@cmss.chinamobile.com>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org,
	xuanzhuo@linux.alibaba.com,
	guwen@linux.alibaba.com,
	lulie@linux.alibaba.com,
	13057616121@163.com
Subject: Re: [PATCH v3] eea: do not credit TX completions without a matching descriptor
Date: Wed, 16 Dec 2026 11:01:16 +0800
Message-ID: <20261216030116.36715-1-guohongyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179738885587.3294.16809683903541693398@kernel.org>
References: <20261216022918.36188-1-guohongyu@cmss.chinamobile.com> <179738885587.3294.16809683903541693398@kernel.org>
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
free descriptors, the queue never stops, the free-meta list runs
dry, and __eea_tx_desc_fill() dereferences the NULL returned by
eea_tx_meta_get().

The change was not tested on real hardware. I have no EEA adapter.
The code compiles and there is no behavior change on the happy path
where every completion maps to an in-flight descriptor. Testing on
real EEA hardware would be appreciated.

These answers are the same as for v1 and v2, where the same
questions were asked
(<20261204071314.345908-1-guohongyu@cmss.chinamobile.com>,
<20261207085158.366882-1-guohongyu@cmss.chinamobile.com>).

Best regards,
Hongyu Guo


