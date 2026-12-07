Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613338;
	b=ZYiAnfz0j4l0lozZugugx9BIf04PgBBKt6OS5DIJW7jgKV2vJlm25oXVaP6jhvrzsqvO
	 FPEiwQAUYPK76AsUl+hii2ZQSFTWeTa0npwoS+ljTWangqXA5243AqtwX4hPRY1Amibp3
	 oEu+szQhxpHDFD/koJaiu5z6ydddN5i/4rNGjf0pjEEjn8ifdDc2dwYbmsAergJP6XUT0
	 RLCeNLGZD0PluEnBb+ZozzyCfYwv6HPwcsG+BpQE4lPJwA8Tj9GqISIPhAZ90ljaIYl75
	 msLczh3e7nUSF4jY8EESPdRPcOWKhi6jPlU8x0/b1YCX51Kb2cuQdhb2JXEKq/dkp3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613338;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rBAR49qfS10hZo0iRlOxIrX5vAmm04VaCR0Lu0ubbfI=;
	b=H1oREJUmWohY8e0k4ZHITu8Ymie1763fQ/FzInUI7k35+FkzpDUTSM6N/13Gn17zdor5
	 GUWEt0jzdzTl5kxInLs7AvJRKVnVv+V0AJ0j5gOyGnbkyFobOs75wzHREY9hykxIWGKjQ
	 eHk4yPxDWAg8sb5ZbbDmwUFq7My/KPyTW9UwFedylw8GYeP/+VRXCwOY4629B04OZeZ3d
	 Eq4Rgwx8Cio8AheBEukmhdcloEHmOi0LXZryteQ8E/JTccDd5TXBBG46lpePz53dkiu98
	 JBWMY7mL4+BY2bUfaMtbV+mIm5L1U0TxS0hDXlpFqgUvTRqfE1jQbG6w0fcSsF2n6+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=WXxOO+t3;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65C73606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 03:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=WXxOO+t3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=WXxOO+t32i4xuKU1undKiV9pQbvLskhK7JCXZpSmamcjNfzoVo/tiu1np3tCipuwT2B6EUgVa7YIt
	 gU0AiPsReMGTXAr03ZCU1kYkh9nlCjhe+0hoQuz0FjeCWWYfVN3BW8X+K1SXp/eHPYX2s8eFYZ2EH4
	 vsPrAXAG6LCpiqHM=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b1624cf5b3-92cc7;
	Mon, 07 Dec 2026 11:15:28 +0800 (CST)
X-RM-TRANSID:2ee16b1624cf5b3-92cc7
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.112.32.189])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b1624ce81b-ea286;
	Mon, 07 Dec 2026 11:15:28 +0800 (CST)
X-RM-TRANSID:2ee16b1624ce81b-ea286
From: guohongyu <guohongyu@cmss.chinamobile.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	xuanzhuo@linux.alibaba.com,
	guwen@linux.alibaba.com,
	lulie@linux.alibaba.com,
	13057616121@163.com
Subject: Re: [PATCH] eea: do not credit TX completions without a matching descriptor
Date: Mon,  7 Dec 2026 11:08:00 +0800
Message-ID: <20261207030800.363082-1-guohongyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179645345464.3146.6215263158685742861@kernel.org>
References: <20261204062855.344139-1-guohongyu@cmss.chinamobile.com> <179636657003.3305.15898421567218826693@kernel.org> <179645345464.3146.6215263158685742861@kernel.org>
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

All three findings are legitimate. A v2 is on its way: the fragment
unmap is added, the commit message drops the replay claim, and
eea_ering_cq_ack_desc() now calls eea_ering_cq_skip_desc().

pw-bot: cr

Hongyu Guo


