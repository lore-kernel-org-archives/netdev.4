Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298654;
	b=WnOrFJFXBOiGNK6q3t0DygWN8PSLqRjEultISjyrTYWzVoce6iCEmFULPHRwy/COiYeB
	 IPxsQomlLBLpIhms3PaRH6h9WIMiEzIndcKi/fDYtw7jcNteVvrs2xcsDGydSzOZvrLZI
	 nwbjrHRrISYiNh/TdWfoPdKc0sC2i1jsKENiptCY/XJOFtJzdLO3M7IYSm6q/0rg6gF7r
	 vph+TAMp/v8vtOixv7o3UPTnCVt94roIWGEpAlKoOGVcEddlU29LjIWYOrf/R8PuTMGm7
	 nzk7O9GnqsES+lVVHdwDVAAVHhYXpJgz341scg9IvU4Y6/vI3/Dn47f0CTvItLD9pog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298654;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=FO1ox4QVka8rDG5lHigQ2pqymH3E1HwrGfBt4CJcGg4=;
	b=KGeOfjp2C6rSHOv0sWkgmpPVAdJB3/fcE93/NBASbdku+6VgpH8rLETiFxK2Bn6X4ziL
	 sz1hf0NjSOFxVPL05WLTBmEqF3UUJbDujFdrwOsVKHjgZX7CYlMX/c2UhUzk7JKf6uWzn
	 Z9oxDl0HCpTSlUyIDRHZfOb06LwicNF9pqZTBmD5B18CNkfd6MvjKo0dDayGisAeBKlkL
	 PGFGvG9pI90ZzaAe0sNEsTpVwMztNrNtOoPwG90ZHkBA2j9ImauP93Q0VnqU+VWqDdfZV
	 u/KrZC7rtcnQqqpDiQURcOFuwr4VSrYa3gWrHA4CCNhPM3kVaQkXSgtEP4zv1TXDUqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=M67VXIl+;
	arc=none smtp.remote-ip=95.215.58.182
Received: from out-182.mta1.migadu.com (out-182.mta1.migadu.com [95.215.58.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 527E6606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 15:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 527E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=M67VXIl+
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WJUJ1vayaWX7QDrL9tnanjte9mnpm11O3203/9TpU6s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798298651; v=1; x=1798903451;
 b=M67VXIl+nPhVEJPd//i1gpW6GYwlFh8Rsc/u1ffaPeZNNBtYuH06WJY94rUZxxx8xvnUttYl
 hfkx3XiQShuVri34slwoOYbDaPmu6YxT0al955QTzG63TjSctt7BImeRuxvRjnjp/AWILQlqxWz
 +R3n0tHzRE0ccVcWr6NYaYqk=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id aee8901dd31b9334;
	Sat, 26 Dec 2026 15:24:10 +0000
X-Mizu-Trace-ID: aee8901dd31b9334
X-Migadu-Flow: FLOW_OUT
Message-ID: <ef84493b-5449-4280-b693-0410c3293239@linux.dev>
Date: Sat, 26 Dec 2026 15:24:09 +0000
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
Subject: Re: [PATCH net 1/3] ptp: Initialize sts for each sample in
 ptp_sys_offset_extended()
To: Saeed Bshara <saeedb@amazon.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org
Cc: Miroslav Lichvar <mlichvar@redhat.com>, Jian Shen
 <shenjian15@huawei.com>, Jijie Shao <shaojijie@huawei.com>,
 Huazhong Tan <tanhuazhong@huawei.com>, Yufeng Mo <moyufeng@huawei.com>,
 Guangbin Huang <huangguangbin2@huawei.com>,
 Andrei Botila <andrei.botila@oss.nxp.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>,
 "Radu Pirea (NXP OSS)" <radu-nicolae.pirea@oss.nxp.com>,
 Arthur Kiyanovski <akiyano@amazon.com>, Amit Bernstein <amitbern@amazon.com>
References: <20261226114652.3854815-1-saeedb@amazon.com>
 <20261226114652.3854815-2-saeedb@amazon.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261226114652.3854815-2-saeedb@amazon.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 26.12.2026 11:46, Saeed Bshara wrote:
> ptp_sys_offset_extended() declares a struct ptp_system_timestamp on the
> stack, sets only its clockid and passes it to the driver's gettimex64()
> callback. The core then evaluates sts.pre_sts.valid and
> sts.post_sts.valid and copies the snapshot times to user space.
> 
> Drivers are expected to fill the structure with ptp_read_system_prets()
> and ptp_read_system_postts(). The only in-tree gettimex64() callbacks
> that do not are hclge_ptp_gettimex() in hns3 and
> nxp_c45_ptp_gettimex64(); they return 0 without touching sts. For those,
> the validity checks and the copied times are read from uninitialized
> stack. If the leftover valid bytes happen to be non-zero, the check
> passes and uninitialized data is copied to user space.
> 
> The structure was already uninitialized before the valid flag existed,
> in which case the leftover pre_ts and post_ts values were returned.
> 
> Initialize sts at the start of every sample, so that each gettimex64()
> call starts from a known state. The two drivers above now fail
> PTP_SYS_OFFSET_EXTENDED with -EINVAL, like clocks that are disabled or
> unavailable, instead of returning stack contents. The following patches
> make them fill sts.
> 
> Fixes: 361800876f80 ("ptp: add PTP_SYS_OFFSET_EXTENDED ioctl")
> Signed-off-by: Saeed Bshara <saeedb@amazon.com>
> ---
>   drivers/ptp/ptp_chardev.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/ptp/ptp_chardev.c b/drivers/ptp/ptp_chardev.c
> index dc5865e95f77..5b95b982dd28 100644
> --- a/drivers/ptp/ptp_chardev.c
> +++ b/drivers/ptp/ptp_chardev.c
> @@ -351,7 +351,6 @@ static long ptp_sys_offset_extended(struct ptp_clock *ptp, void __user *arg,
>   				    ptp_gettimex_fn gettimex_fn)
>   {
>   	struct ptp_sys_offset_extended *extoff __free(kfree) = NULL;
> -	struct ptp_system_timestamp sts;
>   
>   	if (!gettimex_fn)
>   		return -EOPNOTSUPP;
> @@ -376,8 +375,10 @@ static long ptp_sys_offset_extended(struct ptp_clock *ptp, void __user *arg,
>   		return -EINVAL;
>   	}
>   
> -	sts.clockid = extoff->clockid;
>   	for (unsigned int i = 0; i < extoff->n_samples; i++) {
> +		struct ptp_system_timestamp sts = {
> +			.clockid = extoff->clockid,
> +		};

no need re-init it every time. single zero-init in the beginning of the function
will make it good enough

>   		struct timespec64 ts;
>   		int err;
>   

