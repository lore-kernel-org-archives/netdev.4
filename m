Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776652;
	b=Eg4af3KKR332+DHGfTFhpaGbLz4BD1VhGj7NILzT3A3QJczik8c8Hji7Ja+A8yHhnsyx
	 mmpQlBn83TTsAykTbNeiZcmrkOkNXS2bpOW4iOecTSLB55baqPjjwJQc94fWqB1mYOaQI
	 npvKd0qvQmJ2ZfToM/FjxI8uF4Snh0sKJ1LxY3QQCIyatp9rkDM7KvHTBfaG50ArYp7uF
	 LE0dlqAm8GYooAuyg6o7aNpIIr3bhblQiuCrVMa+RLgSQYYsrrSuqTeaEylPd4PzWtq4B
	 sief92SFyqgr2CjspkdKTu3AhPdRwR4NKNbNLPYDRhiXesYFoojg9WRUejX8eT4G7eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776652;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qQVTLuZZMoVJ8tmMKjH4exhAM2mSu6X3PxHSv00JjZs=;
	b=sCQhySjY9RYneuT4L+EQsdKbJft3Rm2UFK/KoLDKlzaEk7FV/l9UvEP24F6UQiz0c4hs
	 QEu/76hxS039YGG9NvsU2O0vBIKCXk8Lp1WjijWfBfzoOVz8mbEChXtpy4cve2Hhgj5Bn
	 bRqvr5p2EHUBwionm7Dt5vuTH0dsZURnaf16bX5UgQMxIS1OGzwEMFhsYGVbi8HJbknEL
	 1UwtxdPP2Z+pIxbgRRvlu9eAjwNU6WsJnIyCCmCAsNnJkkGDTAcFReAFZrHXsandorxbb
	 5NprUg/Yl9giCE0lcyxizQShlPd+fMAuxRr0XFEgxny8ibzMUdJ0JGJzoaaiehcMCpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=e61s+l1j;
	arc=none smtp.remote-ip=91.218.175.74
Received: from mta0.migadu.com (out-74.mta0.migadu.com [91.218.175.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7810606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 14:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7810606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=e61s+l1j
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3mmMnDIfnMQJFw3kfHrsBjuDCGvAvIKHXon5gYByHeU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797776649; v=1; x=1798381449;
 b=e61s+l1jx78txxHrBVqT1Hloh+WyxEElQVLNsIT1CFQLL4FpzjYHvxnzXrEN39BVcivI/vrk
 hFE5aT5dRbm7YmfmTEYWS5FbPSMgTozwx55Kf318cc/IlHOT57/eOuKRLuqGHp+s6rZrXNS6LWg
 NpKYy8c/RG693i/VpPz5dG3I=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 910a7f5d675ea9d9;
	Sun, 20 Dec 2026 14:24:09 +0000
X-Mizu-Trace-ID: 910a7f5d675ea9d9
X-Migadu-Flow: FLOW_OUT
Message-ID: <73f3c488-4d7b-4e30-92c1-255e59a21028@linux.dev>
Date: Sun, 20 Dec 2026 14:24:04 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ptp: ocp: handle missing signal output resources
To: Jianqiang Zou <jq.zou@outlook.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Sagi Maimon <maimon.sagi@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Bin Yu <byu@xidian.edu.cn>, Mingyu Wang <25181214217@stu.xidian.edu.cn>,
 Xuan Tang <26031212449@stu.xidian.edu.cn>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <TYCPR01MB11607AB43FC9D08A395E6F586895A2@TYCPR01MB11607.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <TYCPR01MB11607AB43FC9D08A395E6F586895A2@TYCPR01MB11607.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 20/12/2026 03:43, Jianqiang Zou wrote:
> From: Jianqiang Zou <jq.zou@outlook.com>
> 
> ptp_ocp_summary_show() can visit a signal output whose interrupt resource
> was not registered. Skip that summary entry when signal_out[nr] is NULL.

Could you please prove this statement with the execution flow?

> The corresponding genN signal attribute is still exposed by the firmware
> capability, so reject writes before changing cached state and guard the
> enable helper against a NULL resource as well.

I see where it comes from. New ADVA HW in some cases exposes less than
originally pre-defined amount of singal generators while device
attributes stay constant. Instead of adding NULL checks let's stop
exposing meaningless attributes by adding is_visible callbacks to
attribute group.

Please, add Sagi to receivers of the patch as current maintainer of ADVA
boards code in the driver.

---
pw-bot: cr
