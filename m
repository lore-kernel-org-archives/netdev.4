Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798061626;
	b=V7vL8n9EqY5s8mnJuGKZAZjG+W5MUnVmKcV356NYJ1g7+QIabvvA++vBKTAvCds3lNdt
	 Q/7e8zjKQrhwEipu6zozAqqMiPaqGVNvwoTHOl22u3ugLuUNv+l3Xyz1961ZD2YXB9XoP
	 18khfnemFguQMeo90grX64oQ5AP5ZRP9JtLTLpFW5ELkE+5Nb2594LPICxidqE61OOZpX
	 8HNYBgdkSy87yVOx9y9+gAg1Yqk2zIEykTqj8r241lpWOEXSO+yr5x3Oh8KqC10JoHFsJ
	 9PneuSyONbjvYYgXPkW/hx7sIO85FOXxFh7jk4vYY7/IH6nmEr+FHtN9t9NRHGSRrPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798061626;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PMp/n2EN2jLahbb/oiscTI+LJgjkhrKwa1RBDPIhPsk=;
	b=0DWqDQDO9punYP639tK4c3O481cxZG/mrcvJ8/K8KDAgQnR1P7KcVd0fIGoEzHKuBRJT
	 adBxdbqS1V3ALatQ0Jg+WZbvn0eNnOB54b6cydAH3kuKRz4ozh4KUIntTG1mTsummhofJ
	 UPvQgeovcoggpGKsJEwnSYFJupHY8HUpsvm3IEgX0gRHNgx+DeRoPfQgfKjTlLAHxrs/I
	 fAI9Es0SjWL9QwGirMDz4T1SLldMLF49eW5myxkc8ooQTc3Nz2zzwp+5gfQjDuwHj4MGA
	 H5sw/7lyxmoWbTLEGwNzl4a8oQmgS50aM/vNCsFl9KvfEOgvoQ4roksM7NKNO0fIrag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="WXkEng/L";
	arc=none smtp.remote-ip=91.218.175.84
Received: from out-84.mta0.migadu.com (out-84.mta0.migadu.com [91.218.175.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56C37606A31F
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 21:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56C37606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WXkEng/L
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pc+WqSF8ewa0dkb20+jrNxCQnRO+yMYdVXdKLoWox+w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798061623; v=1; x=1798666423;
 b=WXkEng/LYpdKshwNS0ieRn62xDGYm8XRk0gaEOXRINB9+nUZRovTzMqP8leV6Wzodvlp2cKq
 cyl0ZqODzAk4dizuyJKk3/IqowFcJWOXoAHqLdOZ9c+ZypWEoH2q5WGt9W/FedWLKtPYy4HLEIU
 c/LjsCVsuct9RiOheIOg96Ug=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 288d7b84f03c2121;
	Wed, 23 Dec 2026 21:33:43 +0000
X-Mizu-Trace-ID: 288d7b84f03c2121
X-Migadu-Flow: FLOW_OUT
Message-ID: <11a8b0d9-a93d-4309-8ba1-d15a64cd5a2e@linux.dev>
Date: Wed, 23 Dec 2026 21:33:42 +0000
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
Subject: Re: [PATCH] ptp: idt82p33: avoid deadlock cancelling extts_work under
 lock
To: Keqin Zhang <2024302183046@whu.edu.cn>,
 Richard Cochran <richardcochran@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <179790680528.243262.10256152203091994006@whu.edu.cn>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <179790680528.243262.10256152203091994006@whu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 02:33, Keqin Zhang wrote:
> idt82p33_gettime(), idt82p33_adjtime(), and idt82p33_adjtime_workaround()
> acquire idt82p33->lock and call _idt82p33_gettime() ->
> idt82p33_extts_enable_mask(..., false), which calls
> cancel_delayed_work_sync(&idt82p33->extts_work). Meanwhile,
> idt82p33_extts_check() acquires idt82p33->lock, deadlocking if extts
> polling runs while ToD is read or adjusted.
> 
> Use asynchronous cancel_delayed_work() in idt82p33_extts_enable_mask(),
> matching idt82p33_extts_enable(). idt82p33->lock already serializes
> extts_work against _idt82p33_gettime(), and
> idt82p33_ptp_clock_unregister_all() performs cancel_delayed_work_sync()
> outside idt82p33->lock on teardown.
> 
> Fixes: ad3cc7760dc4 ("ptp: idt82p33: Add PTP_CLK_REQ_EXTTS support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
> ---
> Hi maintainers,
> 
> I noticed this potential deadlock while reviewing the code paths on
> v7.4-rc4 and would appreciate your review on this minimal fix.  Please
> let me know if you prefer a different locking order or any adjustments
> to the commit message or Fixes tag.
> 
> Thank you very much for your time and review.
> 
> Best regards,
> Keqin Zhang
> 
>   drivers/ptp/ptp_idt82p33.c | 8 ++++++--
>   1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/ptp/ptp_idt82p33.c b/drivers/ptp/ptp_idt82p33.c
> index ef141311b6c3..a61fd4ce175c 100644
> --- a/drivers/ptp/ptp_idt82p33.c
> +++ b/drivers/ptp/ptp_idt82p33.c
> @@ -327,8 +327,12 @@ static u8 idt82p33_extts_enable_mask(struct idt82p33_channel *channel,
>   	if (extts_mask == 0)
>   		return 0;
>   
> -	if (enable == false)
> -		cancel_delayed_work_sync(&idt82p33->extts_work);
> +	/* Callers hold idt82p33->lock, which also serializes extts_check();
> +	 * final synchronous cancellation happens in
> +	 * idt82p33_ptp_clock_unregister_all() outside the lock.
> +	 */
> +	if (!enable)
> +		cancel_delayed_work(&idt82p33->extts_work);

Indeed, extts_work may deadlock on idt82p33->lock mutex.

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>


>   
>   	for (i = 0; i < MAX_PHC_PLL; i++) {
>   		mask = 1 << i;
> 
> base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
