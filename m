Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643166;
	b=suWfWNEP1PCR177HqU7dbQgluc/WrVeiYT5KiQuhvchJKy8oIFQZsXUjSKPGC7MhhI4s
	 sOrduA9yjZ6c5CIUXUbtEqJ+lXdvVDxX2fhAHm97+HnUslLItaTpc24ddoHEgLK01+gvk
	 yoiaHQQMsYnj4zx/IcpFN4pTHr3rmJKMg5+tW3o9hqkA4bVPfTyWbycp9iVwCgPUQdkcY
	 WJS7yDXShjfboQOwOtZjX3M/c70X38ArXQ4gV+qO5ZtP89oIqQ+RqK08dNERzPmTcmd0i
	 BHfwqXri71iWBV4POVU9Nfi252gYiaatD5Ai5nH0EjUitExu+ol8MReTH+8Q7K59yKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643166;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=tAmNt8uktngzC5i/Ip7fDZr6+wr4i3IKZjwkpG2xXdQ=;
	b=ta9UIcVkQOec+AAuj8Roc80ifrgz4xraM5ZNHfp2Nh6e1Yg+zbHidkHgv+UIfHwVgG6X
	 cdhV0VWhwyHHg6m73BOOevukngWfroFy5fqz9p0GgRqs8EtfAzv86Or07fua9VRmYG9gh
	 C0yidyZMwYQ11+nKIg4sCjzTdrB0Mai+DjPVwye8ca3C2DTUP5lXe6UD8RDRId92eiIfo
	 hVvRgv6QAgH3wKEgcdCvZQQcQpmVvFj1qb7jC4FwsgBPsVk2VWmkRBf3Syd+5x6eEqQi9
	 G1/yNBqQLeivJKkRg67/JgPWbaDCjZ5BRgdmdBkVOX/Cg6pm8ypioqT31lk6KJ1a6ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=wNA1l2LD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=F1hmEOjk;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iWaq7Rs1;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=0tV94yx+;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F50606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 15:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F50606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=wNA1l2LD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=F1hmEOjk;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iWaq7Rs1;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=0tV94yx+
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 5133C227E1;
	Wed, 30 Dec 2026 15:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1798643163; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tAmNt8uktngzC5i/Ip7fDZr6+wr4i3IKZjwkpG2xXdQ=;
	b=wNA1l2LD+ZD+SwyNdPNH1hsx12/iPitqc+fQHXOWrlEgAfdcNxCxcvwf2Fjfq87LOCjhCp
	JRoZaARayxI0UeVcZgwje9dApQOwAEaCqncL4fb22LP9O8GdpnURm9OwHPydjeYoqgi3Ob
	4N2zFLXtvjf96QrkI6d+gH7Sfoo9qhs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1798643163;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tAmNt8uktngzC5i/Ip7fDZr6+wr4i3IKZjwkpG2xXdQ=;
	b=F1hmEOjk9g31K9ZB4wKQMglXh16frs/yF9xAz37rijJl3vlak+5+Td4fupCXxclylEvc9H
	X+DXi/d+udV8QmAA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=iWaq7Rs1;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=0tV94yx+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1798643162; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tAmNt8uktngzC5i/Ip7fDZr6+wr4i3IKZjwkpG2xXdQ=;
	b=iWaq7Rs1XmyRm+LZPYzVRcFWERZImqJb6V+ZKaFe6Tw9cb6NLbAfj+EHjniatgsazl6we6
	xFjfE4neBUk5qVjE5IPzoCASCjuTRni3O44MPMZr+OKetRxyBoMoEB20LYFAZdXKGaHaOm
	3qmb7Q92GXjd2NkE8DY11UuthU/05fc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1798643162;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tAmNt8uktngzC5i/Ip7fDZr6+wr4i3IKZjwkpG2xXdQ=;
	b=0tV94yx+uwAu+DLemq4zHnUEfDSpNBBE0g/RIzvUnx5pp4oGAPWr3jq/FLA436yt8vkomf
	K37FNMQCvZPn7gCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A00F313496;
	Wed, 30 Dec 2026 15:06:01 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id AyeyINkdNWvHNAAAD6G6ig
	(envelope-from <fmancera@suse.de>); Wed, 30 Dec 2026 15:06:01 +0000
Message-ID: <d58b5ad3-4f3e-4036-b7d5-42a6b4a70fe0@suse.de>
Date: Wed, 30 Dec 2026 16:04:15 +0100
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
To: Jakub Kicinski <kuba@kernel.org>, Ido Schimmel <idosch@nvidia.com>
Cc: Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261216113212.GA1917794@shredder> <willemb.332bb7b19078e@google.com>
 <20261219063938.29ef2848@kernel.org> <20261230124838.GA1367402@shredder>
 <20261230070320.04e72f37@kernel.org>
Content-Language: en-US
From: Fernando Fernandez Mancera <fmancera@suse.de>
In-Reply-To: <20261230070320.04e72f37@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 5133C227E1
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_TLS_ALL(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Level: 
X-Spam-Score: -13.50

On 12/30/26 4:03 PM, Jakub Kicinski wrote:
> On Wed, 30 Dec 2026 14:48:38 +0200 Ido Schimmel wrote:
>> We are left with some hyperscalers that "liked the idea" and others that
>> "raised interest".
> 
> If you mean me - I don't see any practical use of IPV4=n within Meta
> today or "known future".
> 

FWIW, I think he meant the feedback I got at netdevconf discussion when 
presenting the RFC.

> It's more that for me the patch set lines up with the general industry
> scare about security. I'm not sure we're doing enough strategically.
> 
>> Yet, after more than 5 months, the patches that change the core code
>> do not have a single review tag.
> 
> Maintainers don't generally send review tags on code they can apply.

