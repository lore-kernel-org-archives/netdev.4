Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774982;
	b=XZ+xFiqaUhZBaAHrwy+bqcdPGjOjDRiJzSiyoZg5lFt51CHzmYvpF8oB6wj02XVTSJf/
	 MJbrmfOMcVylgl8WkMhJoBTTOab7hZP0BQM7oUfsJw+sS7LsVEw/GAy7UaVi1nP+F3Ond
	 UEnmo8sLrlkCZIcImFnMM1Zez7vALqX1ABKfIV4ud17OzJxhX/AMoE+DaM6EYt4gNDXWw
	 mtycUWUd/yhceoJ7jJN+XbXijCEb1V+pEI+bg5h+7UGdeF2dli963N/DfvTZj/gmi2nUW
	 RBvhTNeuxOr7FQ9fNsVVfballCv+Cg6uoDXd9RuEDQ06/Y2rFed/zSU7Su+YoUWqu9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774982;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=JXEXfltHVNYtqduewEaUoMbQfOF9vhINF/pDrna2iB0=;
	b=J3RnypOZnUWayW8dvME8KuvJCJAOtB3IfmJZL71zPsTfSQfBkI4Keo/b9NbGFrC1PYIS
	 prBFxmC2flYBlGPWJkCttP4lLt4Tu7+/2bXYRoot5tlfotGx1n8MVvf1Az0SVp8rGglA3
	 xcxX6k5hqhLUWurbe5aSNSYVtXRTiSCQBsEJuOFKvngqR1B0kZ/TEkzi1r2fyGyMXjS7O
	 R3lWa4TgZvlKngig6vXj1zno5opZdVPFqaXTAGiVoOB2opRqZS6dHsWLHKHz+B4FZNu5f
	 sLlBL+JbaMny80/JMY3YDLoMaIpwcERO0Xe72e+iv0JAyOOmi+BGiF0c72geC7kV1IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TIIhy47S;
	arc=none smtp.remote-ip=95.215.58.144
Received: from mta1.migadu.com (out-144.mta1.migadu.com [95.215.58.144])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F04606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 13:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TIIhy47S
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zcXf7fIJxTCd82B56DzNZ1Q6UQvu3tEhIHWVhejpQVU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797774979; v=1; x=1798379779;
 b=TIIhy47Soq2l13aowvS2Y2qHf3w8Xpobl5dBWBksbT3TSJ/zVJkzHn0LZNW3LWPnpV95z/J/
 QOTSGioOvxLL7+nWfKBTjUFbVGuswPejCYXBgNDrMC5Z+4pfyOa3RMH801VEdvBU8Luy58mIq+l
 /TalwSnDDF4DtZAEPokMV/B0=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id af08f6573cb2cfa4;
	Sun, 20 Dec 2026 13:56:19 +0000
X-Mizu-Trace-ID: af08f6573cb2cfa4
X-Migadu-Flow: FLOW_OUT
Message-ID: <eb1a318b-a955-42fd-8ab6-c0e345ebd6b7@linux.dev>
Date: Sun, 20 Dec 2026 13:56:18 +0000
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
Subject: Re: [PATCH net v7 RESEND 2/2] ptp: shut down enabled unassigned EXTTS
 channels on unregister
To: Ahmad Byagowi <ahmadexp@gmail.com>, netdev@vger.kernel.org
Cc: willemb@google.com, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, richardcochran@gmail.com, rmk+kernel@armlinux.org.uk,
 vladimir.oltean@nxp.com
References: <timecard-ptp-core-v7-resend-0-6bad78c9-ahmadexp@gmail.com>
 <timecard-ptp-core-v7-resend-2-6bad78c9-ahmadexp@gmail.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <timecard-ptp-core-v7-resend-2-6bad78c9-ahmadexp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 19/12/2026 08:20, Ahmad Byagowi wrote:
> EXTTS requests can enable a channel without an assigned pin. The
> unregister path only disables assigned EXTTS pins, so an enabled
> unassigned channel can remain armed when resources are released.
> 
> Track successful ioctl and sysfs enables under pincfg_mux. Clear the
> bit on successful disable, including when changing a pin assignment.
> On unregister keep the existing assigned-pin cleanup and send one
> disable for each tracked channel, before disabling PPS. Do not send
> requests to unassigned channels that were never enabled. This avoids
> calling drivers that can change the pin mux on an EXTTS disable.
> 
> The calls still follow POSIX clock unregister and precede PPS source
> release. This patch does not change any driver or any pin assignment.
> 
> Developed with coding-assistant support using the v5 and v6 review.
> 
> Fixes: a60fc3294a37 ("ptp: rework ptp_clock_unregister() to disable events")
> Link: https://lore.kernel.org/r/179579937848.3135.14198689317939903929@kernel.org
> Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>

And in this patch as well...

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
