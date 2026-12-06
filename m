Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586385;
	b=kgeWlaeUUxNW2ZS7R8v1F7eOvZlAeV+qESTY7FBUs/yRUz3VWWYhwdym6D8Z/j3fHygK
	 6qGF0yIu2hhrDL8EFJtvoKRfzCcGGpBbunTkrXx3GJnV874l3Yuo6Js9gJADKOZ4ZKcbO
	 1SyjCfyoZPeKrFONxVct711OOaT3q29N+EGLZG7xCkDcypXXpelUSGg0dhEYLkkZBk5q/
	 WKy7IHBsMoG6vwXolaTbtQFVUSLeVI7i2F2ceYlFnha/CqYrqbv/emh63Qc+ql8M+/B/+
	 oNNSbmxZDehWrg0IXknVbvvJ5qSP7sZGKs107J0864GPxnzdtCPUIDh9cIcv3iqSkOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586385;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=ww7D7mZr4cqz+8k+ueHAdaszO4e0zjuBbUN62GGGT4o=;
	b=oorkOR7ETh57D2BdFrxCda3ZUjyVR3xHZ0Ek2UVs6wzs145Ho5Mxe0J/i+8JaV8Ewt5q
	 fsL3WOE8HYEjRM54ZbpTdTsxy3FkLnNyQ/GbrLAVP3BgAESMZ5II0srfrx18KM1TSh+YQ
	 kIE6CUHreDvCFB5gCLcSq/su1Rid8nbf4VCpA4EylNov122bvPXOXO/jRL5VRxpzWdEXu
	 8EqJ6ZhLPfCS/jdJ2FXuRFv5AJzV8JDcnjTVHwphq5UCtyTavzwCmMzbWT+QlSUQ5PsAL
	 RimuYKa4gFaVhpyas6eTPEGrlz7dIEDh1ORVy1MIaADCM46ysVFb8RLHXA6BZrR4bfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Zmwv/Y6k";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF803606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 19:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF803606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Zmwv/Y6k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796586384;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ww7D7mZr4cqz+8k+ueHAdaszO4e0zjuBbUN62GGGT4o=;
	b=Zmwv/Y6krS/1CgtKabMAe4pyzcoze0eMUIdM7iO3r5frBlpqg0qCYRCrRowKUm7848D2EL
	k33tWxwk2j42rZdnhVuTYqp/MOOlimBGuOF9h2e9lHeio5ge8GCbNxhuqrgjrOpNeiSbR7
	iigoNNuN9vpODf4as0+oOPPKiysSMMg=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-629-8BdZmYrtMFeL-xbPl3Dj3w-1; Sun,
 6 Dec 2026 19:46:19 +0000
X-MC-Unique: 8BdZmYrtMFeL-xbPl3Dj3w-1
X-Mimecast-MFC-AGG-ID: 8BdZmYrtMFeL-xbPl3Dj3w_1796586377
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 964F31955F75;
	Sun,  6 Dec 2026 19:46:16 +0000 (UTC)
Received: from [100.91.101.41] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 6DF6118011EE;
	Sun,  6 Dec 2026 19:46:12 +0000 (UTC)
Message-ID: <c4e0a30c-6e8a-41d8-96ec-0c1ea585fe1f@redhat.com>
Date: Sun, 6 Dec 2026 20:46:10 +0100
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
Subject: Re: [PATCH net] dpll: do not overwrite extack messages set by drivers
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, sashiko-bot@kernel.org,
 vadim.fedorenko@linux.dev, arkadiusz.kubalewski@intel.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 aleksandr.loktionov@intel.com, przemyslaw.kitszel@intel.com,
 milena.olech@intel.com
References: <20261204155246.425636-1-ivecera@redhat.com>
 <179648939103.3146.1181556187853222723@kernel.org>
Content-Language: en-US
From: Ivan Vecera <ivecera@redhat.com>
In-Reply-To: <179648939103.3146.1181556187853222723@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

On 12/5/26 17:49, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The fix is incomplete against its own subject line ("do not
>    overwrite extack messages set by drivers").
> - [Low] netlink: missing NL_SET_ERR_MSG_FMT_WEAK in
>    newline_in_nl_msg.cocci
> 
> --
> 
> dpll: do not overwrite extack messages set by drivers
> 
> When the frequency_set(), esync_set(), ref_sync_set() or
> phase_adjust_set() pin callbacks fail, the DPLL core now keeps any extack
> message the driver already set. Before, its generic "... set failed for
> dpll_id:N" message replaced it. The patch adds NL_SET_ERR_MSG_FMT_WEAK()
> to include/linux/netlink.h for this and uses it in the four set paths of
> drivers/dpll/dpll_netlink.c.
> 
>> diff --git a/drivers/dpll/dpll_netlink.c b/drivers/dpll/dpll_netlink.c
>> index e5380d95f238b..422e3fa3a632a 100644
>> --- a/drivers/dpll/dpll_netlink.c
>> +++ b/drivers/dpll/dpll_netlink.c
> 
> [ ... ]
> 
>> @@ -1186,9 +1186,9 @@ dpll_pin_esync_set(struct dpll_pin *pin, struct nlattr *a,
>>   	ret = ops->esync_set(pin, dpll_pin_on_dpll_priv(dpll, pin), dpll,
>>   			     dpll_priv(dpll), freq, extack);
>>   	if (ret) {
>> -		NL_SET_ERR_MSG_FMT(extack,
>> -				   "embedded sync frequency set failed for dpll_id: %u",
>> -				   dpll->id);
>> +		NL_SET_ERR_MSG_FMT_WEAK(extack,
>> +					"embedded sync frequency set failed for dpll_id: %u",
>> +					dpll->id);
>>   		return ret;
>>   	}
>>   	__dpll_pin_change_ntf(pin);
> 
> [Severity: Medium]
> 
> The subject says the core no longer overwrites extack messages set by
> drivers. Does that also hold for the get callback that runs just before
> esync_set() in this function?
> 
> Earlier in dpll_pin_esync_set():
> 
> 	ret = ops->esync_get(pin, dpll_pin_on_dpll_priv(dpll, pin), dpll,
> 			     dpll_priv(dpll), &esync, extack);
> 	if (ret) {
> 		NL_SET_ERR_MSG(extack, "unable to get current embedded sync frequency value");
> 		return ret;
> 	}
> 
> In ice, ice_dpll_input_esync_get(), ice_dpll_output_esync_get() and
> ice_dpll_input_ref_sync_get() all start with:
> 
> 	if (ice_dpll_is_reset(pf, extack))
> 		return -EBUSY;
> 
> ice_dpll_is_reset() sets "PF reset in progress". These callbacks are wired
> as .esync_get and .ref_sync_get in the ice pin ops.
> 
> So during a PF reset, a DPLL_CMD_PIN_SET request for esync or ref-sync on
> an ice pin would follow this path:
> 
> dpll_pin_esync_set() -> ops->esync_get() -> ice_dpll_is_reset()
> 
> The reply would still carry the generic "unable to get ..." string from the
> core, not the driver's reason.
> 
> The other pin set paths call plain NL_SET_ERR_MSG() after their get
> callback in the same way:
> 
>    dpll_pin_freq_set(): "unable to get old frequency value"
>    dpll_pin_ref_sync_state_set(): "unable to get old reference sync state"
>    dpll_pin_phase_adj_set(): "unable to get old phase adjust value"
> 
> The device-level paths dpll_mode_set(), dpll_phase_offset_monitor_set()
> and dpll_freq_monitor_set() do the same with their "unable to get ..."
> messages.
> 
> Should these also switch to NL_SET_ERR_MSG_WEAK()? Or should the subject
> be narrowed to cover only the set callbacks?

Right, ice sets "PF reset in progress" in its esync_get() and
ref_sync_get() callbacks and the core replaces it the same way. v2 will
switch the "unable to get ..." messages in the four pin set paths to
NL_SET_ERR_MSG_WEAK() as well.

The device-level paths are not affected, no driver sets a message in
mode_get(), supported_modes_get(), phase_offset_monitor_get() or
freq_monitor_get(), so I will leave them out of this fix.

> [ ... ]
> 
>> diff --git a/include/linux/netlink.h b/include/linux/netlink.h
>> --- a/include/linux/netlink.h
>> +++ b/include/linux/netlink.h
>> @@ -143,6 +143,13 @@ struct netlink_ext_ack {
>>   		NL_SET_ERR_MSG_MOD((extack), msg);	\
>>   } while (0)
>>   
>> +#define NL_SET_ERR_MSG_FMT_WEAK(extack, fmt, args...) do {	\
>> +	struct netlink_ext_ack *__extack_weak = (extack);	\
>> +								\
>> +	if (__extack_weak && !__extack_weak->_msg)		\
>> +		NL_SET_ERR_MSG_FMT(__extack_weak, fmt, ##args);	\
>> +} while (0)
>> +
>>   #define NL_SET_BAD_ATTR_POLICY(extack, attr, pol) do {	\
>>   	if ((extack)) {					\
>>   		(extack)->bad_attr = (attr);		\
>>
> 
> [Severity: Low]
> This adds a new member to the NL_SET_ERR_MSG* family, but
> scripts/coccinelle/misc/newline_in_nl_msg.cocci was not updated to
> know about it.
> 
> That script lists the extack helpers from include/linux/netlink.h and
> include/net/genetlink.h. The list includes GENL_SET_ERR_MSG,
> NL_SET_ERR_MSG_FMT, NL_SET_ERR_MSG_WEAK, NL_SET_ERR_MSG_WEAK_MOD and
> NL_SET_ERR_MSG_ATTR_FMT, among others. The script flags message
> literals passed to those helpers that end in a newline.
> 
> NL_SET_ERR_MSG_FMT_WEAK is not in that disjunction. A later caller
> that passes something like "frequency set failed\n" to the new macro
> would therefore not be reported by make coccicheck.
> 
> There is no runtime impact, and the four dpll callers in this patch
> are fine. The list has been brought in sync with these headers
> before, though. Could you add NL_SET_ERR_MSG_FMT_WEAK to the
> newline_in_nl_msg.cocci match list, either in this patch or as a
> small follow-up?

I will add it as a follow-up in net-next. The match list in stable trees
before v6.15 differs, so a cocci hunk in this fix would not apply there.

Thanks,
Ivan

pw-bot: cr

