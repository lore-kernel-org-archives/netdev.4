Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776096;
	b=aVqtK5abUnAhBcCxW87oN4gXtzmTldNBqaXiy2v0ajSs2puO4bQzsmqLb07DRjzlhjVI
	 5wH7u4uSoWHJniZH4i9ziDoPXZddUNvk9Hsm2k7ZbR7cvuN/ClDO8li7da8R8my+5ByTo
	 Z7OW9xcT6Ga//WlI2Kh/2Qql1WPYwsrTJmowdZdKGv+CRpuZvp15DJmZsjwndDf0xQd6n
	 v4SverHIqR+cf9MgN7xHFQPJcAACX37Fob3dW4Q0NAKzAwSqFvvdC1J6CgLWfTm1LQI+s
	 4mM82b5oeAyUeQS2rFAiP8FhY6FQaqZNpkHlghcm9qtUkyETO24q4rzZ/VIy1aXSxQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776096;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Qwlin/LE4wWEdKRew9F1OHoAt66wqn+OAwW7Odg1oSQ=;
	b=zO66H5v/4CntQaXanicKRgyJx6QE/1VBWrvbg8MPEaTLC3E4qxLplzG/Bo+drSXVFfuC
	 /HbERPix54WUWF7uQLf4pVC0uObpcj10sOY0ulJiP/x3tqt40leUhNVRpZshSTnC5/lWt
	 NChQ7fEnllTM7aXwXs+2+l7qiiVmI1wJZVMMW21DWRgvThSHo6WM/PmORCT77zCuG5Y3g
	 Re0Pft5MAEN2qX5DQT3JEBHOAekZ0f0qd1vG9Je/6eB8e96pghrHOWJtXSE4zp4g3ZWB2
	 gWMW36FU9y/nkMIC2eMqG9BHeiS7MXwYgDPZT7W1RDUuZXAW91blzzy11wXvhHAhFdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=f6FGXCK7;
	arc=none smtp.remote-ip=91.218.175.18
Received: from mta0.migadu.com (out-18.mta0.migadu.com [91.218.175.18])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488B3606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 14:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 488B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=f6FGXCK7
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xJoVxn8MXlD7Io586b30nUaxFXP4yHeJonwL8hbe2EE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797776093; v=1; x=1798380893;
 b=f6FGXCK7I0kViCYB7uT4Ftm7gaV4y2rKbDFzGLBz+UPaxndKkNmgWHnzDAFfQFVt9daw9ZW3
 8UYpa0DdNd6ns/oNQyfJ0oSQyIk6efHIWT4B6VSnLXRcULFbcoeVpY2tWZj2VvI4P05UD47QlXE
 vRBtXmcP5249U5tFVd6x4wRY=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7a0f87b9b4e8eb70;
	Sun, 20 Dec 2026 14:14:53 +0000
X-Mizu-Trace-ID: 7a0f87b9b4e8eb70
X-Migadu-Flow: FLOW_OUT
Message-ID: <ca082511-b1c4-4e31-ad62-132b06e70466@linux.dev>
Date: Sun, 20 Dec 2026 14:14:51 +0000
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
Subject: Re: [PATCH] ptp: ocp: initialize system timestamp clock ID
To: Jianqiang Zou <jq.zou@outlook.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Bin Yu <byu@xidian.edu.cn>, Mingyu Wang <25181214217@stu.xidian.edu.cn>,
 Xuan Tang <26031212449@stu.xidian.edu.cn>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <TYCPR01MB116074E6255BBF4068168903D895A2@TYCPR01MB11607.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <TYCPR01MB116074E6255BBF4068168903D895A2@TYCPR01MB11607.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 20/12/2026 03:43, Jianqiang Zou wrote:
> From: Jianqiang Zou <jq.zou@outlook.com>
> 
> ptp_ocp_signal_set() uses only the PHC timestamp and should not collect
> system timestamps. ptp_ocp_summary_show(), however, reads the pre/post
> system timestamps and therefore needs an initialized clockid.
> 
> Pass NULL in signal setup and select CLOCK_REALTIME for the summary
> snapshots. This prevents either path from sending an uninitialized
> clockid to ktime_get_snapshot_id().
> 
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Co-developed-by: Mingyu Wang <25181214217@stu.xidian.edu.cn>
> Signed-off-by: Mingyu Wang <25181214217@stu.xidian.edu.cn>
> Co-developed-by: Xuan Tang <26031212449@stu.xidian.edu.cn>
> Signed-off-by: Xuan Tang <26031212449@stu.xidian.edu.cn>
> Signed-off-by: Jianqiang Zou <jq.zou@outlook.com>

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
