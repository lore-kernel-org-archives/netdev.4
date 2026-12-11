Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.77.167.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995705;
	b=mNHyOSZYulUJ+ZUYUuP5GL+nvPDd4IkheuqekCUb0Z+xu5AFKCopeu2RKgCQ9/5Mmu1s
	 iJQNEgEIpaELtnztIuZW8+P5o0tewlYmlYK8ahUgUV0m39sUrHfdEWHwmdf6mYUFJW5Df
	 dRubvJwVfsYC4fzFfxx8lknCYyqxRpI+L45T22Mk2S2D4jioJf5/kSIcZbsDwylEnfQSI
	 Cwz8tZ98S7JPm3QoVL4wmETIxxHJU+H9VZUa9Fd0615D7ZjRVRuf3HN2u4X7oc/dt3BwG
	 Eso+aUQ2rU4Iq/BKvDVizEyZBBx6rMCyOuEERjsVqOUHOV1ndSQKWft9NQQtN9ldhow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995705;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Received:MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:X-Sender:User-Agent:Content-Type:
	 Content-Transfer-Encoding;
	bh=sfXs0C25UF9cym94SM78iq33F/sHGw5dkQVWFKkzzH8=;
	b=wSBgYzPlKCE2mjKjS9DYynp+x2F85bCfZrsMkssThAN44wuKk8aPtVfLVjPpgKFUoN50
	 23Ibp/sRj4Y0jfV8n9DDEVTgYF3PxWdrD2gMgcX3BTAccz1TBoB+kVsHTnxn6rkCuCf0p
	 OMyodGazrfgUXXQYSZqrPcEk5Y7QTJ/xAm3mkxJ3rRFAR3myyqgpZI93P4uqiUe3WZw3j
	 KsT5Az2RNmxLWr5rU/RChPAT6kBongrRY0V/QdmcmEGcVIBOqgKk1+pfnAjOPF/1DeoDy
	 DlaHxQx/bqVH/cg330/iGNrZyp7CICz4vjHutWGs/ifKxnact9cePuuklMoye+bhxPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ens-lyon.fr;
	spf=pass smtp.mailfrom=ens-lyon.fr;
	dkim=pass header.d=ens-lyon.fr header.i=@ens-lyon.fr header.a=rsa-sha256 header.s=2024 header.b=wWJwJxbI;
	arc=none smtp.remote-ip=140.77.167.80
Received: from lxc-smtp1.ens-lyon.fr (lxc-smtp1.ens-lyon.fr [140.77.167.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2412E606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2412E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ens-lyon.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ens-lyon.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ens-lyon.fr header.i=@ens-lyon.fr header.a=rsa-sha256 header.s=2024 header.b=wWJwJxbI
Received: from localhost (localhost [127.0.0.1])
	by lxc-smtp1.ens-lyon.fr (Postfix) with ESMTP id 4ED8B221965;
	Fri, 11 Dec 2026 14:28:16 +0100 (CET)
X-Virus-Scanned: by amavis-2.13.0 (20230106) (Debian) at ens-lyon.fr
Received: from lxc-smtp1.ens-lyon.fr ([127.0.0.1])
 by localhost (lxc-smtp1.ens-lyon.fr [127.0.0.1]) (amavis, port 10024)
 with ESMTP id uuFDg2qb0UzB; Fri, 11 Dec 2026 14:28:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ens-lyon.fr; s=2024;
	t=1796995696; bh=sfXs0C25UF9cym94SM78iq33F/sHGw5dkQVWFKkzzH8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=wWJwJxbI+TIkyrZG52XsG5z793JwYtQfPyHvjoN0nWCRvHF0fTA+Hh1x0lh23Ahdc
	 Of/EEEFObDFVflHUrmXXT6FEPQMEXc765AO43784SagqkG6tNugBcHc2MD/Qj6+V8U
	 C63B55onjQ8p15DzPw/mLHo/UiYRoZ9EbQ83tzW+LF0Djfob45Xal8qqcOU+erybGj
	 UwOdz52IahvMlhLJIEpJWcm6nNXzdtpankByuU/is6120qZBBjugrw8STRT27HbrE7
	 AI/dkRAYDAasCsfOdF0wYgA+Ey9Lxk0ZRRxRxL8uXb/68wW3yM/q0wHXRbnkirfam/
	 2Eoz+o55YDV2g==
Received: from webmail.ens-lyon.fr (lxc-m2-webmail2.ens-lyon.fr [140.77.167.53])
	by lxc-smtp1.ens-lyon.fr (Postfix) with ESMTP id 1CBE122159F;
	Fri, 11 Dec 2026 14:28:16 +0100 (CET)
Received: from butineur (par  []) by  [140.77.167.50]
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 14:28:16 +0100
From: Andreea-Carina Deaconu <carina.deaconu@ens-lyon.fr>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, Thomas Begin <thomas.begin@ens-lyon.fr>
Subject: Re: [PATCH] net/sched: fq_codel: choose random fat flow to drop from,
 if multiple are equal
In-Reply-To: <willemb.254a3f5cb1849@google.com>
References: <b080aa835ab7e3a9b715fb3ee06c447b@ens-lyon.fr>
 <willemb.254a3f5cb1849@google.com>
Message-ID: <2e7432e28f1ea31a918c89f1a6fa9369@ens-lyon.fr>
X-Sender: carina.deaconu@ens-lyon.fr
User-Agent: Roundcube Webmail/1.3.17
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit

Noted, will send a v2.


On 2026-12-11 04:14, Willem de Bruijn wrote:

> Andreea-Carina Deaconu wrote:
> 
>> Original bias: When the FQ Codel queue capacity is reached and we
>> proceed
>> in fq_codel_drop() to drop packets from the "fat flow" (the flow with
>> the biggest size), if there are two or more equal "fat flows", we 
>> always
>> drop from the first flow found (the flow with the lowest index).
>> 
>> Fix: When searching for the "fat flow", keep a candidate count and, if
>> there is more than one candidate, choose a random one to drop from.
>> 
>> Reported-by: Thomas Begin <thomas.begin@ens-lyon.fr>
>> Reported-by: Andreea-Carina Deaconu <carina.deaconu@ens-lyon.fr>
>> Signed-off-by: Andreea-Carina Deaconu <carina.deaconu@ens-lyon.fr>
>> ---
>> net/sched/sch_fq_codel.c | 25 +++++++++++++++++++++++--
>> 1 file changed, 23 insertions(+), 2 deletions(-)
>> 
>> diff --git a/net/sched/sch_fq_codel.c b/net/sched/sch_fq_codel.c
>> index e0fcda26f..b63d3a3de 100644
>> --- a/net/sched/sch_fq_codel.c
>> +++ b/net/sched/sch_fq_codel.c
>> @@ -13,6 +13,7 @@
>> #include <linux/in.h>
>> #include <linux/errno.h>
>> #include <linux/init.h>
>> +#include <linux/random.h>
>> #include <linux/skbuff.h>
>> #include <linux/slab.h>
>> #include <linux/vmalloc.h>
>> @@ -139,8 +140,9 @@ static unsigned int fq_codel_drop(struct Qdisc 
>> *sch,
>> unsigned int max_packets,
>> {
>> struct fq_codel_sched_data *q = qdisc_priv(sch);
>> struct sk_buff *skb;
>> -       unsigned int maxbacklog = 0, idx = 0, i, len;
>> struct fq_codel_flow *flow;
>> +       unsigned int maxbacklog = 0, idx = 0, ties = 0;
>> +       unsigned int target = 0, match_idx = 0, i, len;
>> unsigned int threshold;
>> unsigned int mem = 0;
>> 
>> @@ -154,7 +156,26 @@ static unsigned int fq_codel_drop(struct Qdisc
>> *sch, unsigned int max_packets,
>> for (i = 0; i < q->flows_cnt; i++) {
>> if (q->backlogs[i] > maxbacklog) {
>> maxbacklog = q->backlogs[i];
>> -                       idx = i;
>> +                       ties = 1;
>> +               } else if (maxbacklog > 0 && q->backlogs[i] ==
>> maxbacklog) {
>> +                       ties++;
>> +               }
>> +       }
>> +
>> +       if (maxbacklog > 0 && ties > 0) {
>> +               if (ties == 1)
>> +                       target = 0;
>> +               else
>> +                       target = get_random_u32() % ties;
>> +
>> +               for (i = 0; i < q->flows_cnt; i++) {
>> +                       if (q->backlogs[i] == maxbacklog) {
>> +                               if (match_idx == target) {
>> +                                       idx = i;
>> +                                       break;
>> +                               }
>> +                               match_idx++;
>> +                       }
>> }
>> }
>> 
>> --
>> 2.53.0
> 
> The goal of breaking fat-flow ties uniformly in fq_codel_drop() looks
> reasonable for net-next, but this patch cannot be applied because
> Roundcube Webmail wrapped lines and converted tabs to spaces. Please
> resend as [PATCH net-next v2] via git send-email or b4 send (CCing the 
> TC
> and netdev maintainers), keep idx = i in pass 1 so the RNG and second
> scan (starting at idx + 1) only run when ties > 1, and use
> get_random_u32_below(ties) instead of modulo.
> 
> pw-bot: cr
