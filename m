Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131509;
	b=4GZ6uHP/UgSObT09RkP8d7bwo3XhAWLcGmnPOkR2JiHoQT3NFF5Pq4VLloaiEpCVzqAJ
	 bCyHQ5RqoiZIzJxSRnukErqKZSVPukRAlXXVzhJfB8Dgp7zFd2n/O99j7cvaQygyg/D+V
	 js1JFHK1bmAICD/rCD/Z60ufZmmRk49wsB8oC+U1sbOddp9p0FeafGYBwEblpB2F+tgbk
	 egAo0pQspJg1MBmm3jlGrk1u41fo38jJF674hcBEow1wJp6V/MDYl3CiipF3B/Bq9AGvm
	 tCYodXC4rBGa/YDHyZFhO/jJj2B9HNr4VEVcfEqg2na+R+hgyZtG1bG1r54PYpGD+hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131509;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=GVuntMRJC58Vxs/mQmWojtWUj6kIo322PrV8WAEydYs=;
	b=ZnV5s2ncJCCajT0kXdjm6gfIqBcV0/wi2ekXvZEaEyN8s1OTXabFwCAn+rzmDUiticIg
	 qK1RP24xwj/vYrRmtW3CPdlgkjDEuvl0XYqKe4NDvNzImZLDWfD4cu8F4jSP63LcoSvYE
	 mgbJROkx4dsJDvAFxwBOlsw15Dfs7dbL3lhZ7zRVwksNRG2iUHX6lCrz4XloKMafPvSb2
	 YUsMhjbUekf4ayOze0fnB1qtEiIlmcQgqL2ekD3YfkmyWRMsfBCHH/vh+x1FskOPoI1rx
	 fVTolmWGySsupE2x26aytFFw27BkosraW3ryhzXzGZuUhsy/3vtaDkS4zXPr4f+K9XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="oZJV+Wp/";
	arc=none smtp.remote-ip=91.218.175.209
Received: from out-209.mta0.migadu.com (out-209.mta0.migadu.com [91.218.175.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07FD5606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 16:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07FD5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oZJV+Wp/
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CElqhLzb+d023J1kDJkmFXdPalP2wKXKkTzf0gk6SKI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798131506; v=1; x=1798736306;
 b=oZJV+Wp/3FkjkO5qcynnnyQR6Qqt56mnlgRreApzea25QVL7LcQDW6Wzo7CWJZZ7466sg1jB
 7GuA533ET9q26HHo1cCxagiJkPs7cV92WVn6IsK4rYeGPcY48vjhrQYy3axHTqtuorhmKhA5GWc
 ldPmxLdTWE65dAibCmwUvW2g=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 653a7147beb5579b;
	Thu, 24 Dec 2026 16:58:26 +0000
X-Mizu-Trace-ID: 653a7147beb5579b
X-Migadu-Flow: FLOW_OUT
Message-ID: <862e0876-0451-49d7-9b44-ba1127d5608b@linux.dev>
Date: Thu, 24 Dec 2026 16:58:24 +0000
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
Subject: Re: [PATCH iwl-net 1/3] igc: restore PTP frequency adjustment after
 reset
To: Chwee-Lin Choong <chwee.lin.choong@intel.com>,
 intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
References: <20261224131856.2169324-1-chwee.lin.choong@intel.com>
 <20261224131856.2169324-2-chwee.lin.choong@intel.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261224131856.2169324-2-chwee.lin.choong@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 24/12/2026 13:18, Chwee-Lin Choong wrote:
> igc_reset() calls reset_hw(), which clears the 1588 timer registers.
> igc_ptp_reset() then restores the PHC time, but not TIMINCA.
> 
> TIMINCA holds the frequency correction set by igc_ptp_adjfine_i225().
> Its value after reset is 0, which means no correction: the PHC keeps
> running, but at the raw oscillator rate. It drifts until the PTP servo
> corrects it again, so every reset causes a frequency jump. This happens
> on interface down/up and on link setting changes with "ethtool -s".
> 
> Save the value in adjfine and write it back to TIMINCA in
> igc_ptp_reset(). The driver can keep its own copy because only software
> sets TIMINCA. Take tmreg_lock in adjfine so it cannot race with the
> restore.
> 
> At probe, adjfine has not been called yet, so ptp_timinca is 0.
> igc_ptp_reset() then writes 0 to TIMINCA. This is the same value the
> register has after reset, so the PHC behaves as before this patch.
> 
> Tested on I226-LM with phc_ctl from linuxptp v4.4: set the frequency to
> +100 ppm, then reset 5 times with "ethtool -s" and 5 times with
> interface down/up. Without this patch, the PHC drift against
> CLOCK_REALTIME changed by 99.9 ppm after every reset, so the whole
> adjustment was lost. With it, the drift changed by less than 0.1 ppm.
> 
> Fixes: 5f2958052c58 ("igc: Add basic skeleton for PTP")
> Signed-off-by: Chwee-Lin Choong <chwee.lin.choong@intel.com>
> ---
>   drivers/net/ethernet/intel/igc/igc.h     | 1 +
>   drivers/net/ethernet/intel/igc/igc_ptp.c | 6 ++++++
>   2 files changed, 7 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/igc/igc.h b/drivers/net/ethernet/intel/igc/igc.h
> index 17f213cc93e4..e427047df771 100644
> --- a/drivers/net/ethernet/intel/igc/igc.h
> +++ b/drivers/net/ethernet/intel/igc/igc.h
> @@ -327,6 +327,7 @@ struct igc_adapter {
>   	struct timecounter tc;
>   	struct timespec64 prev_ptp_time; /* Pre-reset PTP clock */
>   	ktime_t ptp_reset_start; /* Reset time in clock mono */
> +	u32 ptp_timinca; /* Last TIMINCA set by adjfine, restored on reset */
>   	struct system_time_snapshot snapshot;
>   	clockid_t snapshot_clock_id;
>   	struct mutex ptm_lock; /* Only allow one PTM transaction at a time */
> diff --git a/drivers/net/ethernet/intel/igc/igc_ptp.c b/drivers/net/ethernet/intel/igc/igc_ptp.c
> index b40aba9ab685..986295323fb5 100644
> --- a/drivers/net/ethernet/intel/igc/igc_ptp.c
> +++ b/drivers/net/ethernet/intel/igc/igc_ptp.c
> @@ -49,6 +49,7 @@ static int igc_ptp_adjfine_i225(struct ptp_clock_info *ptp, long scaled_ppm)
>   	struct igc_adapter *igc = container_of(ptp, struct igc_adapter,
>   					       ptp_caps);
>   	struct igc_hw *hw = &igc->hw;
> +	unsigned long flags;
>   	int neg_adj = 0;
>   	u64 rate;
>   	u32 inca;
> @@ -65,7 +66,10 @@ static int igc_ptp_adjfine_i225(struct ptp_clock_info *ptp, long scaled_ppm)
>   	if (neg_adj)
>   		inca |= ISGN;
>   
> +	spin_lock_irqsave(&igc->tmreg_lock, flags);
> +	igc->ptp_timinca = inca;
>   	wr32(IGC_TIMINCA, inca);
> +	spin_unlock_irqrestore(&igc->tmreg_lock, flags);

scaled_ppm is stored as adapter::ptp_clock::dialed_frequency. why do you
need another storage, and locking just to recover the value?

>   
>   	return 0;
>   }
> @@ -1329,6 +1333,8 @@ void igc_ptp_reset(struct igc_adapter *adapter)
>   
>   	switch (adapter->hw.mac.type) {
>   	case igc_i225:
> +		wr32(IGC_TIMINCA, adapter->ptp_timinca);
> +
>   		timadj = rd32(IGC_TIMADJ);
>   		timadj |= IGC_TIMADJ_ADJUST_METH;
>   		wr32(IGC_TIMADJ, timadj);

