Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637488;
	b=yr/4OUQnOt35QTPDZ89buxQMBajN+7XuxeBUp2dZlvKLy/IkWGwIOGpm+a+ek0Tt62Cp
	 Q2eSp6z7jqB0ul112yXwAsJKNrYfabVTAo/GNmWIR5ddzCLxEqgo4a1dRs1j9gSWZdgci
	 Z/RU4n8xHQg+E1TnXoiDPtXTOO3EpujE8BUW3am2wcRYbtdcu3B3zCS9EbQC1MWDk/vq4
	 HhjjoA8dLQ8lkIYN+91X1z1AFaYTJDPVZsIbvSQUolVcx9OA8sWFeOizbcIGK13zH3oN/
	 nteY/nUPkTRwQijdx3m1SOuHKkw4NoRzw7GUC4d6/NbVJC6MSytRjHnVUK74PTQ/Jwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637488;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=tIfM1TjZxNde7P9FYDhGvW3EVBI3OCsVR95vSKjIJB8=;
	b=jQF0d/UZERVncTNmV/f3JgIWLI6cuUfmTOGtPonBNg2aPwGkZhHMxne0RD+0slocxtmw
	 lfv5sYrE7qGcZ64cee/YFcIFT2JiXcAKYkO0IOlgQpOonkhyIXI94TWMBnd6HERotThj4
	 wrYSmXtgFlRjDu4prhmLv9D048mH8yRFPQeIdwZftfYQaYSkQ2ed2SJUWSqC70jT21l2Y
	 A38aNiAwiaSUuaNIRhko2+PtY7Rk2Vi6Spg6lTMQ47KGFXTCqCc6gNgReaCB7Nk71tbjV
	 XwHSsoo6mGooJtk6IbLAsHom+1AN5b7Sfe3DUdFABsi9q139LQCe1ogPvDjab8A9n7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QpP+DJV4;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=J907e32T;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QpP+DJV4;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=J907e32T;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1020A606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1020A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QpP+DJV4;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=J907e32T;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QpP+DJV4;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=J907e32T
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id B39422276E;
	Wed, 30 Dec 2026 13:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1798637479; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tIfM1TjZxNde7P9FYDhGvW3EVBI3OCsVR95vSKjIJB8=;
	b=QpP+DJV4lhB4rx7bF1U/4+O42j/+mWIvv2PCIXItbLf+nDYgtrduD1Sfnr04nlLWB00JX/
	1KrN8aM+5p2PSUemaxryTqU65n3yetw/yAUFbpf+BlrMRQcqXunF+uVT5dLSYZAhDDxtiE
	bDAAXGyVrs0hqyzTfKBfzTwEAkEnPfs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1798637479;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tIfM1TjZxNde7P9FYDhGvW3EVBI3OCsVR95vSKjIJB8=;
	b=J907e32TuQIErMUHJALpU63MK8lh6nQN8lr+xj5A0/35YTdE2QB0KvFo6z3yw/CJM2S1zV
	mdecNRM6J4LksNCQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=QpP+DJV4;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=J907e32T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1798637479; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tIfM1TjZxNde7P9FYDhGvW3EVBI3OCsVR95vSKjIJB8=;
	b=QpP+DJV4lhB4rx7bF1U/4+O42j/+mWIvv2PCIXItbLf+nDYgtrduD1Sfnr04nlLWB00JX/
	1KrN8aM+5p2PSUemaxryTqU65n3yetw/yAUFbpf+BlrMRQcqXunF+uVT5dLSYZAhDDxtiE
	bDAAXGyVrs0hqyzTfKBfzTwEAkEnPfs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1798637479;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tIfM1TjZxNde7P9FYDhGvW3EVBI3OCsVR95vSKjIJB8=;
	b=J907e32TuQIErMUHJALpU63MK8lh6nQN8lr+xj5A0/35YTdE2QB0KvFo6z3yw/CJM2S1zV
	mdecNRM6J4LksNCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0AB4E1349B;
	Wed, 30 Dec 2026 13:31:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 4Ju/OKYHNWvnXgAAD6G6ig
	(envelope-from <fmancera@suse.de>); Wed, 30 Dec 2026 13:31:18 +0000
Message-ID: <fc212188-2b06-455f-96ec-60cae6992cbe@suse.de>
Date: Wed, 30 Dec 2026 14:29:27 +0100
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
Subject: Re: [PATCH net-next v5 00/16] Allow compiling an IPv6-only kernel
 network stack
To: Willem de Bruijn <willemb@google.com>, Ido Schimmel <idosch@nvidia.com>,
 Jakub Kicinski <kuba@kernel.org>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261216113212.GA1917794@shredder> <willemb.332bb7b19078e@google.com>
 <20261219063938.29ef2848@kernel.org> <20261230124838.GA1367402@shredder>
 <willemb.28a05f9a61505@google.com>
Content-Language: en-US
From: Fernando Fernandez Mancera <fmancera@suse.de>
In-Reply-To: <willemb.28a05f9a61505@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MID_RHS_MATCH_FROM(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.50
X-Spam-Level: 
X-Rspamd-Queue-Id: B39422276E
X-Spam-Flag: NO

On 12/30/26 2:20 PM, Willem de Bruijn wrote:
> Ido Schimmel wrote:
>> On Sat, Dec 19, 2026 at 06:39:38AM -0800, Jakub Kicinski wrote:
>>> Are you both objecting in principle or due to the high CVE count right
>>> now?
>>
>> The timing is certainly bad, but I'm objecting to making a change of
>> this size without proper motivation. The reduction in size is not
>> significant and Fernando agreed that the number of CVEs does not justify
>> the change.
>>
>> We are left with some hyperscalers that "liked the idea" and others that
>> "raised interest". Yet, after more than 5 months, the patches that
>> change the core code do not have a single review tag.
>>
>>> The fact that we support IPV6=n but IPV4 is always there feels
>>> a little backwards in 2026.
>>
>> IPv4 is still in widespread use in 2026. If we were to write a kernel
>> from scratch we would probably make it optional, but that's not the
>> case.
>>
>>> Maybe we can set a timeline for revisiting the refactoring? Certainly
>>> doing this sort of reshuffle in the LTS release would be slightly
>>> helpful (so v7.9?)
>>
>> Well, as you know, this would only help 7.9.y. Older LTS kernels (used
>> by many) would still be affected.
>>
>> I don't mind revisiting this, but it should depend on users explaining
>> on the list why blocking IPv4 at runtime is not enough for them, and not
>> on a specific release.
> 
> I don't object in principle, and see the elegance in allowing IPv6-only.
> 
> Just don't find that convincing enough a reason to justify the cost of
> all the code churn. Which has real cost in complicating backports.
> 
> If code is not moved into separate _ipv4.c files, but only guarded by
> ifdefs (say), that reduce that concern.
> 
> According to my LLM that is plausible and would reduce the patch from
> "~13,200 changed lines to ~800–1,000 lines".

It is plausible and actually it was my first try. I confirm that it can 
be done. Maybe I misunderstood it, but I thought we should avoid using 
ifdefs as it makes the code uglier and harder to understand.

I decided to use the _ipv4.c path because there was already an _ipv4.c 
file and a situation where code were splitted in the past.

Thanks,
Fernando.
