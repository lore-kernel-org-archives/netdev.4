Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696364;
	b=mAJBdM1E2gwJPxlc4sFQF2fWZpOBXfIJlddMZea9glBuH/YhqOOaMA/g8leQQSXG/3XH
	 ZBk82fTIF+L+dLQHd6YLky0PbVh1TCT1os8J9xamxXizx8sFB8qcGbBC2W6Y+cjXU3iCG
	 7uReGEOVCvSEML0Cxw9J5cHrK8D+kf3VwRbvFba2uBwV+0hnssKFDuUbL2akKtW5WQLXF
	 TmwHt+DyFl7LKbIdNgm/HcZ/ttdV3Ei6g01KhE43wXRJldw0yeGtxH+LDTx3FLbj0QpQl
	 gREiSWIygoLmCzcADBewqLk8Haqryyo2k+8LrzES+8+1gnNbxkrxfDMyYcKAhT93RFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hJPWJM8GPA20/mCKIxl4dPveIsdZJ2CZYK6MzAiB7zw=;
	b=n9p0QOaeAmUTx4c3FU+oGdXo6/lu2PqMSeoEchTIze/lbCoaUC4H6McZCLmFCTNcWhKH
	 QW/ucaDqsI3zM6iOnLJkpWpR/wk26YkGv4OilWgebRwH468xKBQygjaXJJ9CcG6ntMaZZ
	 WFjO17Gb/5agjqifUrccUZOf6TCawk05h7gvTfmbrjHDbVnjmRIGYXox7Gdw0z860n92f
	 XUYEW6yqK/AjHKyc7w9bLdBEV+Vrnzz5k/t0RRPuH82bo8Q2l6nGJP1I0YsIspxRU5M71
	 NLMtG/ShqqKCnRzn5TPbv5bjfz4gOjz79OnpAZ4ESAyEFaNejJWD6hOtmpTO0EzdLUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HRjfC0V/";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48003606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 05:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48003606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRjfC0V/
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38af265f23cso17247249eec.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 21:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696363; x=1799301163; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hJPWJM8GPA20/mCKIxl4dPveIsdZJ2CZYK6MzAiB7zw=;
        b=HRjfC0V/32IGPWLKjlKtVFelZ9SHfhI20Oq31R5+ykvsZ1RmkR1SDh2YkJNADtBpLO
         uOJqUaQVNW8AqEvyTdh1QGOvdzi9V/RSzOlwzCDOzmHXPea4MufuZ3LUrSn8LBi9gfIj
         DHfCcV4r+EBXNBg0OwF94b2Esd7PZ19Y66Wz2rsMwj1m8rdK/asGNqWMA1gqK7kAAe3k
         Af9WfKYjzR642tZ8wHO7GPIw7DEp1oEy8dEaAfLwhk+nDUus9YxJzXILNHxxcVeLI9If
         imAhzaVBlCdKLUn7zILILWJXcItdBdlc1sHJQYq7Go+fybxKN0jDBeH32SbLmGrVsHJH
         7a5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696363; x=1799301163;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hJPWJM8GPA20/mCKIxl4dPveIsdZJ2CZYK6MzAiB7zw=;
        b=o8mT3uk6Sm1yHbsm950OOFzk8k6CFTVQBdQrm5AFE+ubf3MJby8Q8cgh62io1Pd7wh
         V8bOxF8XwNEioVR+v6w/aSsVhingM9rrBkkUbSZoZSSZUDOU96HSHkN8IscHGL/ZOgXW
         3pazZaj7b2wU1tcRTZ607bC6dd4ajzJN+uGr3avH0INJZSn6Y/f/7b0QOP5tIA42RZ2w
         deIeqUIWDbcpb4DrWklspnxN4zPwOBmh5kp7pVIrNqmkv3wY31OZqQDS7+7G8U+P+gCP
         hURe2Y0FO+H8Sl6iUy3Ids+eIWmycpPPQZgDrJFTv+KSD9py106+uuwtqExnU0jLwemO
         wk7g==
X-Forwarded-Encrypted: i=1; AL+hErHf1cxKG/Fycd+vRZs6ocjOcUEakRgGLpDBqlPtqjPQP3mkgPnZSutzwsfqgksq+1UcfVV2FuA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMG3MR939C3VN5FCPN60FODtKlbCCHMQMsDmxfRYw3ltrFc20o
	H0px4apMZfcURhZTa6AdkaIgsB5jJ1YL45KyjWu/Mlz5+mlrAzXlwAbJ
X-Gm-Gg: AZFdTZekbALyyT6S5c9iqyn2UFq4ffVpN993zFjHnRybRGX4vhjHRsmsjrwTEXldC/j
	+a1IkyaBgwaiTFGrgldTlu9WKMwQBK8UCclHktGDvqR9zGDf6CtnfcteFobRUSEcVPxAcvZBLBa
	JP4jRbREEiEhDjMaKPwCVA+T8Sjg0lOG5/XP2zf8RrInnjyEIw4kvBGsBmAGs+AE3Gh3d3x9Jo2
	dZR+npr6+k9zwXyy8g5q+ZuDLmZZG7LWq8lsnl01i5HrnqA9fGSrvdzMuBmMgf6PuUEACRnh6tt
	8Oo7M9BamWa59UmqQo8ZfZArNE7Yxl2sXRdNNNCWUm+2M4NyFsfctwKj7zeeSidDf77XGU+ydq6
	S2nlhTMfg4ED/8hO8cloVib1pWIckg5Nz9Vnp0V/dWjfqikzQWFKG+K5rGT+QgxF2xCIeovDUKA
	jcZ2L5/uvEAuRAP3WUm/IxmAq0tP0NFEBccb2V3jXwJ8cIZOY19QMbIDz9VoPiQk0MzORjYs04h
	0uPsZObivT2NWKDCCc9IsPnxDVFlaEJKaF97HdNiWjqLPj9YJhrEDkXJnrf2Q203BlbgGARQwbI
	mgxgKGVfUzQZkusJ9XB5uLSmbO2ZkCPl41s=
X-Received: by 2002:a05:7300:dc05:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38b182d2085mr38009542eec.7.1798696363276;
        Wed, 30 Dec 2026 21:52:43 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm67565293eec.22.2026.12.30.21.52.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:52:42 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	=?UTF-8?q?Andreas=20F=C3=A4rber?= <afaerber@suse.de>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Cristian Ciocaltea <cristian.ciocaltea@gmail.com>,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-actions@lists.infradead.org
Subject: Re: [PATCH net] net: ethernet: actions: fix remove drvdata and teardown order
Date: Thu, 31 Dec 2026 13:52:36 +0800
Message-ID: <20261231055236.2177185-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179864527800.3287.1547228444116096768@kernel.org>
References: <20261230153421.1756984-1-0xbeac@gmail.com> <179864527800.3287.1547228444116096768@kernel.org>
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

This issue was discovered with an experimental static analysis tool we
are developing and confirmed by manual code review of owl_emac_probe(),
owl_emac_remove(), and owl_emac_reset_task().

As noted below the '---' line, the patch has not been tested on physical
Actions Semi Owl hardware; it was compile-tested with W=1 on x86_64
(0 errors, 0 warnings) and validated in an x86_64 QEMU guest with
CONFIG_KASAN=y using a DT-overlay harness (reproduced the pre-fix crash
in owl_emac_remove() and verified 10/10 clean iterations post-fix). I
will include the discovery details in the commit message if a v2 is
needed.

Regards,
Yuansheng
