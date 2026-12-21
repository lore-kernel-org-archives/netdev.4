Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850524;
	b=uOig6zdSXU/lrEkOF6XeRnOQlMKb0gta6/xqGCu4kbTYe0EJafsgkdu99Oo7tBAKO6Dm
	 8Obgg/9m3dSJm9wI6y7/SQNlBfu9zhyH26vG3YZgtKE3WXxn1NUqbHEonKsGrmlAD0Ipk
	 TU5+qAyfhmRPz9DMUwyY5X5Lw7JFFYOr8ax61+p/qZy5s2gZRHjSA7qs6joq/zsVu8ke5
	 n89JHnVvZKt7mj9BoaYJyRrW+06CJS3C4grtLt3p+0wEoPbSnkUo5A5z6CmKrFRpIfd1l
	 W6xkk+HqkcSeoizyvq387lBVDsJ3OWZJLw/zNGpkrUcsip9DIF00rn6yiPdfuwlCv2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850524;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=o52ybNNEUqTFIEN/VB56aV969mDK9ULbcvMRJVs30QQ=;
	b=n+FL5HzM0IaMfiZkHZC0ruKy9aCrz0+T09E//fvBTZt0JmWg/cQ/M0cgZOUlGKdt+3R1
	 XoOytazabckrtaqGnHn+AbVJi2rk1RuzV2zIrbTuFFneqVGzhhbrMfJZLfSTPq2yrh2we
	 KYh0ovLvp6P+SZYN2XnmEXLTP5wmHioUhS+/Mo4XEZzdEK4l5DvzN/DNcKTQacHwPujA/
	 qrhz1HD5G3SktFRgCL0o0PmHOy80h93GARKrm7ptxKqb0h9Qk3QsPP6a931Y4IjHJ982Q
	 8LQuLm8uMP7tqnEHGQqHAfo2IjxU71+88y+xGezi9dSYLp18KXkmFqPrsu/vaX1VrDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dGUFoqzf;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KPRnWSla;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dGUFoqzf;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KPRnWSla;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64955606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64955606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dGUFoqzf;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KPRnWSla;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dGUFoqzf;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KPRnWSla
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1C2CF21FDB;
	Mon, 21 Dec 2026 10:55:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797850521; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=o52ybNNEUqTFIEN/VB56aV969mDK9ULbcvMRJVs30QQ=;
	b=dGUFoqzfSMb9lyMgfr/LhyernlYXUnhK0uHCyVLTeJ23CPSr59Ul+FyH/gWy1/ku6PjrV9
	QrogQkc/Wx33kVMTpV5Y8yn6Mnw1aKjEb+mtxFhlVhxE+Mgwwl1OctcGxh1rU9OxXPo7Ew
	WxTGE23ybGqKlLa/71T8rrCBLI6hUds=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797850521;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=o52ybNNEUqTFIEN/VB56aV969mDK9ULbcvMRJVs30QQ=;
	b=KPRnWSlam8Y012t8Ws4LYfj97o6dSTu5Gef4V14MKC2TeRh/OS4YQ0J9R+oBrg1b2GcvY3
	wXSpquUrJpj94gDw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=dGUFoqzf;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=KPRnWSla
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797850521; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=o52ybNNEUqTFIEN/VB56aV969mDK9ULbcvMRJVs30QQ=;
	b=dGUFoqzfSMb9lyMgfr/LhyernlYXUnhK0uHCyVLTeJ23CPSr59Ul+FyH/gWy1/ku6PjrV9
	QrogQkc/Wx33kVMTpV5Y8yn6Mnw1aKjEb+mtxFhlVhxE+Mgwwl1OctcGxh1rU9OxXPo7Ew
	WxTGE23ybGqKlLa/71T8rrCBLI6hUds=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797850521;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=o52ybNNEUqTFIEN/VB56aV969mDK9ULbcvMRJVs30QQ=;
	b=KPRnWSlam8Y012t8Ws4LYfj97o6dSTu5Gef4V14MKC2TeRh/OS4YQ0J9R+oBrg1b2GcvY3
	wXSpquUrJpj94gDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0FF88134B1;
	Mon, 21 Dec 2026 10:55:20 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id AijDOJcFKWsMTQAAD6G6ig
	(envelope-from <fmancera@suse.de>); Mon, 21 Dec 2026 10:55:20 +0000
Message-ID: <4bc49174-339a-45f3-bcdd-dfd4a10d4edf@suse.de>
Date: Mon, 21 Dec 2026 11:53:40 +0100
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
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org,
 Willem de Bruijn <willemb@google.com>
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261216113212.GA1917794@shredder>
Content-Language: en-US
From: Fernando Fernandez Mancera <fmancera@suse.de>
In-Reply-To: <20261216113212.GA1917794@shredder>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 1C2CF21FDB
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
	ARC_NA(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_TLS_ALL(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Level: 
X-Spam-Score: -13.50

Hi Ido,

Cc'ing Willem too as he shares the same concerns.

On 12/16/26 12:32 PM, Ido Schimmel wrote:
> On Sun, Dec 13, 2026 at 03:24:05PM +0100, Fernando Fernandez Mancera wrote:
>> The primary goal of this patch series is to enable the compilation of an
>> IPv6-only kernel by decoupling the core networking infrastructure from
>> the IPv4 protocol.
>>
>> Historically, IPv4 has been intertwined with the generic socket and
>> transport layers. By untangling these dependencies, this series allows
>> systems to be built with CONFIG_IPV4 disabled. This configuration
>> targets strict IPv6-only deployments, constrained environments, and
>> specialized appliances where removing the IPv4 subsystem reduces the
>> network attack surface. To provide some numbers, 0.3% (32) of the
>> released CVEs since 2025 were strictly related to IPv4 code. While the
>> number is low, it is good for users to be able to disable it if they do
>> not depend on it.
> 
> These numbers are not very impressive considering the fact that CVEs are
> assigned very loosely ("the CVE assignment team is overly cautious and
> assign CVE numbers to any bugfix that they identify" [1]).
> 

Well, I didn't want to use the CVE number as an "argument" per se. Jakub 
mentioned it was interesting to have the number and I agreed so I added 
it to the cover letter.

IMHO, the number itself does not justify the changes of course.

> There are also runtime mechanisms that users can use to reduce the
> attack surface. For example, dropping ARP/IPv4 packets with XDP/TC/NFT,
> preventing the creation of IPv4 sockets using
> BPF_CGROUP_INET_SOCK_CREATE, disabling user namespaces, etc.
> 
> Were these options considered?
> 
> One could argue that with TC/NFT (but not XDP) the IPv4 GRO code is
> still exposed, but AFAICT CONFIG_IPV4=n doesn't disable it.
> 

Yes, that was considered and indeed, it is being used at the moment in 
multiple environments. At last netdevconf, this topic was discussed [1] 
(excuse my poor presentation skills) and several attendees raised 
interest on the topic as they were already using all these technologies 
to reach a similar state. I also heard from several hyperscalers where 
all their datacenter is running purely on IPv6 that they were using such 
technologies to block IPv4. Having said that, they all liked the idea of 
getting rid of them and compile the kernel with IPv6 only.

[1] https://www.youtube.com/watch?v=DsKtkYXwGKo

> If anything, I think this series is going to weaken the security /
> stability of most systems due to failed automatic backports. See [2] for
> an example of a patch that wasn't even automatically backported to 7.3.y
> because of a trivial conflict.
> 
> [1] https://docs.kernel.org/process/cve.html#process
> [2] https://lore.kernel.org/stable/20261109200127-failed-7.3-7308ef8b4a67@kernel.org/
> 
>> To achieve this, subsystems with hard dependencies on IPv4 were modified
>> to use conditional compilation guards. When CONFIG_IPV4 is disabled, the
>> affected packet manipulation routines and routing hooks evaluate to
>> stubs returning standard error codes. The INDIRECT_CALL_INET macros
>> within the transport layer were adapted to safely bypass IPv4 function
>> pointers without penalizing the dual-stack fast paths. In addition,
>> there has been several code splits for UDP, RAW, ICMP or Ping isolating
>> the IPv4 specific code.
>>
>> Every Kconfig symbol that gained a new depends on IPV4 was audited
>> against the code it guards, distinguishing genuine hard link-time
>> dependencies from options that were only conservatively gated.  Where a
>> symbol never depended on CONFIG_INET before, depends on IPV4 || !INET is
>> used instead of a bare dependency, so pre-existing CONFIG_INET=n
>> configurations remain buildable as before.
>>
>> Finally, CONFIG_IPV4 is exposed in Kconfig as an explicit boolean,
>> defaulting to 'y' to preserve existing configurations.
>>
>> The bloat-o-meter diff and size output for x86_64 with dualstack and
>> IPv6 disabled:
> 
> s/IPv6/IPv4/ ?
> 

Yes, sorry for the silly mistake.

>>     text	   data	    bss	    dec	    hex	filename
>> 31608053	8913174	1145484	41666711	27bc897	vmlinux.dual
>> 28809691	8183494	1101724	38094909	245483d	vmlinux.ipv6
>> add/remove: 53/19751 grow/shrink: 65/601 up/down: 740100/-3490467 (-2750367)
> 
> Please provide the output of:
> 
> $ scripts/diffconfig ipv6.config dual.config | grep ' y'
> 
> A fair comparison should only enable in the dual-stack kernel options
> that cannot be disabled today. Otherwise, savings that are not the
> result of this series are attributed to it.

What I see is:

  IPV4 n -> y
+BATMAN_ADV_BLA y
+BATMAN_ADV_DAT y
+BATMAN_ADV_MCAST y
+BRIDGE_IGMP_SNOOPING y
+CIPSO y
+IPV6_NDISC_NODETYPE y
+LWTUNNEL_BPF y
+MLXSW_SPECTRUM_DCB y
+NETFILTER_BPF_LINK y
+NETFILTER_EGRESS y
+NETFILTER_INGRESS y
+NETFILTER_SKIP_EGRESS y
+TIPC_MEDIA_UDP y

But this isn't right either, see the comment below.

> 
> With:
> 
>   IPV4 n -> y
> +CIPSO y
> +NET_SELFTESTS y
> 
> I see:
> 
> $ size vmlinux.dual vmlinux.ipv6
>     text	   data	    bss	    dec	    hex	filename
> 29297648	8280542	1101868	38680058	24e35fa	vmlinux.dual
> 28972134	8236478	1098092	38306704	2488390	vmlinux.ipv6
> 
> A reduction of less than 1% in size.
> 

Hm. I see, that is fair. But it is hard at the moment to provide a real 
*final* bloat-o-meter number as in 16 patches I cannot adapt all the 
subsystems. For the record, this is the diff I see for x86 default 
config and ignoring the optional that shouldn't go away in the future.

$ size vmlinux.dual vmlinux.ipv6
    text	   data	    bss	    dec	    hex	filename
29584161	8279894	1119140	38983195	252d61b	vmlinux.dual
29197475	8231486	1114468	38543429	24c2045	vmlinux.ipv6

So yes, ~1.13% reduction, 0.44 MB although I believe that the reduction 
would be a bit more in the future due to more code being compiled out.

> And:
> 
> $ scripts/bloat-o-meter vmlinux.dual vmlinux.ipv6 | head -1
> add/remove: 5/1436 grow/shrink: 30/177 up/down: 50858/-373899 (-323041)
> 
>> Performance testing:
>>
>> Basic TCP performance validation was conducted using iperf3 on an AMD
>> Ryzen 9 9950X between two bridged virtual machines. These benchmarks
>> verify that there are no obvious performance regressions.
>>
>> Kernel / Configuration            Traffic Type    Offloads ON     Offloads OFF
>> ==============================================================================
>> net-next (Dual-Stack Baseline)     IPv4            20.8 Gbps       7.22 Gbps
>> net-next (Dual-Stack Baseline)     IPv6            20.4 Gbps       7.55 Gbps
>> net-next (IPv4-Only Baseline)      IPv4            20.9 Gbps       7.86 Gbps
>> Patched (Dual-Stack)               IPv4            21.8 Gbps       7.77 Gbps
>> Patched (Dual-Stack)               IPv6            21.7 Gbps       7.35 Gbps
>> Patched (IPv4-Only)                IPv4            20.9 Gbps       7.91 Gbps
>> Patched (IPv6-Only)                IPv6            21.1 Gbps       8.06 Gbps
>>
>> Follow-up for this series:
>>
>> Future work decoupled from this initial series includes expanding
>> Kconfig adaptations across remaining kernel subsystems to support an
>> IPv6-only environment. This includes patches for network bonding modes
>> that assume dual-stack availability and analyze Netfilter nftables
>> expressions and connection tracking to ensure pure IPv6 operations are
>> fully independent.
> 
> CONFIG_IPV4=n doesn't seem to be very usable with this series. No
> firewall / XFRM / NFS / MPTCP / multicast snooping, etc. IOW, even with:
> 

Yes, I have more work queued up related to this which will enable all 
these subsystems with IPv6-only. I didn't include them in the series 
because it would be too big to review.

> 104 files changed, 6824 insertions(+), 6331 deletions(-)
> 
> more code movement is expected.
> 
>> The main structural cost of this series is the code movement from
>> splitting IPv4-specific logic into new files, which will make git blame
>> and bisection across the affected files more cumbersome than a purely
>> additive change. Where possible, IPv4-only branches were expressed as
>> runtime IS_ENABLED() checks relying on dead-code elimination rather than
>> ifdef blocks, to keep the preprocessor-guard footprint as small as
>> possible.
> 
> Not only. As I mentioned above, this series will most likely increase
> the number of failed automatic backports, which will reduce the
> stability / security of existing systems.

But that argument would limit most of the architectural changes. I am 
afraid this could limit more and more changes in the future and well, 
not going to lie but I don't see a way out. Probably using preprocessor 
guards would reduce the code churn but it goes against our usual style. 
And I think that it would make the code much more confusing.

Jakub mentioned delaying this until 7.9 which is the LTS one as it would 
help with the backports. That is fine for me, I can keep rebasing the 
series until then if that is better.

> 
> Is this series motivated by an actual production use case that cannot be
> addressed otherwise? So far, neither the security nor the size argument
> seems to justify the churn. TBH, it looks like the goal came first and
> the motivation later.

It is motivated by actual production use cases. They can be addressed 
otherwise as you mentioned above but this change is convenient for those 
users.

The motivation came first when I saw real interest on the IPv6 built-in 
only series. Then, I asked people around to understand if someone needed 
this and started experimenting with the series, ending up in the RFC 
that was discussed at netdevconf defining the goal. FWIW, this series 
does not meet the goal, as more subsystems need to be adapted but it 
sets the ground work needed for that.

Thanks for the feedback and attention Ido, Willem! I really appreciate it.

Thanks,
Fernando.
