Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630380;
	b=NXb/6fd5n7osYfbMA6SXIPH2SIjjxqq6JrM1Qse38Ec/TFiuIq5Oin8jm4zRPb12QrL+
	 0261/nhxVxKhf8/RrGS/Mv4mZdjkfKx452JjPwPmc+BmnNh9GXlHKo8X7YZg79w+SI1S3
	 sXlJCREpe/qQybakanlLo/SqKHIQNH/rg0b7cC1Z1A/CDs2KzhIqKo058tercTXJANhxs
	 nz/mk1VeT2yR7zCLULnXt9JIlGVjy0HPmHSP449Ft5QuqsMJOqX64ogMaSGuTd4ndBj2V
	 6/YsE04k9n+pF2SE3uqTJbxBsZHy5gzQQ+mvekuxEixjpS8CYDWsfE8Ug/AgC9YrJyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:Content-Transfer-Encoding:
	 MIME-Version:Content-Type;
	bh=doOuTiZ15BGiYHXlIQUxU+y60zJK9vI2C/tTBSzHuQc=;
	b=w4ZYOKW/4p0RuGq/yl8e5gUuocP5KAopXRCnAYboOb5dH3hUJgqvaNfnBWzsF3mMv9ae
	 ChJC0ArRH8V/WK8Y8fyWjjypGEx+Ds6OJwTlhBpF7cwp43+lAmIJMA50gPWsj28TQ8ZKm
	 O+H6HckBnTNNF9LpODp6syjKBb9+1NHl2KPP/nE7ucWvif/5XvG1PTwUCjMkdPWMhGjs7
	 7wFajZ05Kl9HxjSnvxw1aOuGiloK4A/fqjV6yxP5lJCORACq/6eZePAiAAIWvr3E3e6pb
	 lO5rvxMGmNk0tqmZV1cpuuMdMEGlUqKahQqDQi2m7A5jc9SZRU0qV1s8QaNpIcDXd2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a/4/jLdy";
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A87E606A336
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 07:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A87E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a/4/jLdy
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a13bd8d7so362655e87.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 23:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796630378; x=1797235178; darn=vger.kernel.org;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=doOuTiZ15BGiYHXlIQUxU+y60zJK9vI2C/tTBSzHuQc=;
        b=a/4/jLdyi3MXeqo7u3lG1JgzO4qk+8MnIbbXECYSPC1BOUAFjbytx6WtcLliGsbARS
         kyVpzpLxpDP3tVtFBjaXZ4Qu9gCJncRr7diKZM+2iITmLVP3qIvx3TcmdLyAcOTkGR3p
         RtzVjAA02/qhvqHccjc2DaUIfwKRrbKkiqbCmc7LuLbHEWAPNY0AwXoY51yDCvACJIZq
         9knPXCBUAscGcb58KjRc7oFfysZcjSLSqs0W1xHhLdumlPtSJiiDZmAd7n1p9J5CxfIf
         8gEQBeyMlGfvvlh3x1LJRs7bw8IlbXxTbcUlovijbsXqpsKPa9qpsrbJ2p5hs1Ek55NO
         rB3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630378; x=1797235178;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=doOuTiZ15BGiYHXlIQUxU+y60zJK9vI2C/tTBSzHuQc=;
        b=rRb/BguvUtFtUlaZBGypIU2GDcMW4SApTUKFsDTopSZnno9d15gx+XFIQp0PCZOjF5
         6a273qZ5ClO/iFhRA2/aUD97bG+nM87UxiaR68XMn2a04x8KfsRw3wDIMkYreDiKjWLX
         RTrX4k4RlzaXk6c67TUTMTBsYAfhNlmIJQ1liLL6cwi3MG1jJO4Pt6WGnwsoZDC7zCrn
         JsHUytHLzLpxIEx/TP/N0n2FtnLLS0N6x9HEoCCzPuOant7DW3ot2AlTiN4V2o2hFxra
         aHH8LU6x0CNAFCPkgMLZacWqb18L5OJpJDskpHHuilgg8K9FLlwtOIpME/ygZ/H4VZq2
         JeaQ==
X-Gm-Message-State: AB4q+uHix3ylTul+eoIMaj8/c+1M/H0y41av6vHZfrrflnZe6t/6S1TK
	BxLnH/A0gz/RmISbUTE4eCvhHo7lbuD1h3elhJff6DHxdVHXA0wh5KmO
X-Gm-Gg: AZFdTZdVI1nGvPCq1dts1F2TuIcIdG6d+mrv5D/INR+blJU5CjGtqnYi8ql06KZmOMc
	gYZfD7CsrcIm+hmHPxzo0Sq2ZNpjTT0kDpuC+pmAPlw7W4zb93/2uyvDY+mOQSLRX5VGR5VqIjk
	ciogotPF5g4AY/mCluWZTjnArPtEG99daVhB2skS+uO2QiMIz/Hfs181fVpMcRwnNRDCfzWuFED
	DcLgZKz9CJjevQ9leZjM8klvvgBV9wQQRueoW2xzPpFoiEs4LnPT6sUCX3Ooi2Pm0cegWSK/H+7
	2tQoJ9Ut5zL0nB6TzzcXy8PBMQ+RzinqCktdsHxSQOBr1XEp0z3It1xALW5kjVHK8BIXaKbG4EI
	/jA/2v5zOJvvqKt797sk3BZt+csZxQGTIkykkaGlmYp0Yvz3LKWuCniyRKAutPWCINWx+mT9V8J
	afrie7lP/1T2Y7W0anvgEK4ul/DoFpq1+43stwaDqYnQKAY6zCQsz+eQ1CIc/ZwGoJ8ZSzirwAu
	mPsjF5Z8IWaPjWI26la27wNhmg1+Lpm7BOJ7Q5yv8D0kNgNHmKtTUPvyeYZyV5gfnB2A4ThC+8f
	t/zWbkYMAGufMy3oDLfXJsiQB1ZvTl95/F6wZbiTImo/D74jYy0a5634
X-Received: by 2002:a05:6512:1102:b0:5c1:4d49:cd70 with SMTP id 2adb3069b0e04-5c38617149fmr2258151e87.26.1796630378195;
        Sun, 06 Dec 2026 23:59:38 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa36ffsm2714748e87.70.2026.12.06.23.59.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:59:37 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH net-next v6 1/3] dt-bindings: net: Add Cortina CS7542 MDIO
 controller
In-Reply-To: <sashiko-outbox-252482@kernel.org>
References: <20261205-b4-cs7542-mdio-v6-0-228e312ff14b@gmail.com>
 <20261205-b4-cs7542-mdio-v6-1-228e312ff14b@gmail.com>
 <sashiko-outbox-252482@kernel.org>
Date: Mon, 07 Dec 2026 10:59:19 +0300
Message-ID: <179663035968.6.14152098522832634192@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format="fixed"

Thanks for the review. v7 drops the firmware initialization sentence
from the binding and explains the preamble restriction. The CS7542
register description identifies a 16-bit MDC prescaler but no preamble
suppression control.

I kept clock-frequency disallowed. Its value would be a requested MDC
rate, and the driver currently keeps the existing prescaler. I verified
the APB clock source on Almond+, but have not established the prescaler
encoding well enough to implement a requested rate.

v7 is at:
https://lore.kernel.org/all/20261207-b4-cs7542-mdio-v7-0-6c0301b27eaf@gmail.com/

