Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798592294;
	b=t2og0fLgmInci1sEpjFarHTBCCYn59qjGka0rJqkFC0e7ilvP6KXitQpmOn5fxrDeTg/
	 RmJqD0KOZ2yOHWRkS1bKnfPWI0c5KVSdxdRUFbeeiZJiRBeaVMiWKnNJ8b1xn1VTqf7ls
	 fl3kSm5hvWQ2j8EVqxHQLP4RTh4CxfMdrsITHlxuJol/QReur6wPPJdDJ6uhDiVCBzVeE
	 eMucVFR9OVK6h1RM8AoSR3bHaQUv7xY72fviN37cwo5/RAKyv7lMqyWXAiL7Z5yV36efh
	 v0ygF7nEok9i6+G3o6tBeOjVzU5scPmhs/KF/sdFCQq6ng+yujSm11pYJ+77luDIccg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592294;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=RrI7ubMX/46EHOPlURSDBUoa8X5tJXj7OXrIXWcJ1ts=;
	b=HJVCYph4YxvJnxlt2NS4zIHrEhIul9H7Hjneoox0Ehs71QqG5kWGQKh3oUNegDUQbmSA
	 /PdJ6/WkT0hiNse7M3NExp5WE8+wQfzIvW+yLbyCpi5+WZCXqTkZbkQ83Y8gDLIXIPn7S
	 8SgNDbukD3rcjd5o/s3CEy1ReJmk2dLzl+DKpjtvN6QFmK0h9i26HIozyDalF8qdaE2jg
	 2LafaPZFIn9NIYSm9rxqXfXOn1Si9YMPKMOBSw6WxpY3NOs+9gaVpSAVyU5BKB2Zxr1Sd
	 xRu2FrSo5U0B/7hR/MF3lQuPOSFtKMefrCsnTuFQmDuQmF0lFV+LQNcEG+dOINB+9HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjBwHeEp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9364E606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjBwHeEp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8C941F000DA;
	Wed, 30 Dec 2026 00:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798592294;
	bh=RrI7ubMX/46EHOPlURSDBUoa8X5tJXj7OXrIXWcJ1ts=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DjBwHeEpXnweSl19LxqsV+vy9XQD3iVZzfKNUfeTt97eWQ0stYyc20LFtb/o2woPT
	 WohyRkUrJnK43Qo1C9fZjVFJqx2v1CXyPFmaj34hEreJzERWOp4Wdz1YosGsmHztQb
	 K/pQytEp5jJeBGtnC5QHloeML06tsRQDkAbA13QlntfBsOPJLaTmB3u6EruwfQ64P0
	 ZtEtNAxC19jOzaLOo2pOzL32l77YgwKs3Z0Zrsi+UsMdRz2LlsY0eCaxNgB+CfFb8I
	 UroTpAONe8fdWLNtMnA5q4Bc3FW6b5rlh2ndCinuhe0JtUJKBoEeLft6vJwLAiGxjO
	 liwzc5sKJkt6Q==
Subject:
 Re: [PATCH net] netdevsim: fix deadlock in nsim_dev_health_break_write()
From: netdev-bot+sashiko@kernel.org
To: industriessnic@gmail.com
Cc: kuba@kernel.org, jiri@resnulli.us, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 syzbot+8fb4b0e16d738d3e9dd8@syzkaller.appspotmail.com
Date: Wed, 30 Dec 2026 00:58:13 +0000
Message-ID: <179859229323.2435140.14113862426951450447@kernel.org>
In-Reply-To: <20261227175736.14720-1-industriessnic@gmail.com>
References: <20261227175736.14720-1-industriessnic@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (3) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] nsim_dev_health_break_write() in
  drivers/net/netdevsim/health.c now returns -EBUSY and drops the health…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  nsim_dev_health_break_write() accepts break messages of up to…
- [Medium] This problem wasn't introduced by this patch, but the last
  part of dummy_reporter_test() in…
- [Medium] This problem wasn't introduced by this patch, but when
  __devlink_health_report() in net/devlink/health.c is called with lock…

--

netdevsim: fix deadlock in nsim_dev_health_break_write()

This commit addresses an AB-BA deadlock between a break_health debugfs write,
which takes devlink->lock while holding an active debugfs reference, and
nsim_dev_health_exit(), which waits for debugfs users to drain with
devlink->lock held. It adds devl_health_report() for callers that already
hold the lock, and makes nsim_dev_health_break_write() use devl_trylock() and
return -EBUSY when the lock is contended.

Closes: https://syzkaller.appspot.com/bug?extid=8fb4b0e16d738d3e9dd8

> diff --git a/drivers/net/netdevsim/health.c b/drivers/net/netdevsim/health.c
> index 3bd0e7a489c32..a9e1b30fde0d2 100644
> --- a/drivers/net/netdevsim/health.c
> +++ b/drivers/net/netdevsim/health.c
> @@ -146,9 +146,14 @@ static ssize_t nsim_dev_health_break_write(struct file *file,

[ ... ]

> +	nsim_dev = container_of(health, struct nsim_dev, health);
> +	devlink = priv_to_devlink(nsim_dev);
> +
>  	if (count == 0 || count > PAGE_SIZE)
>  		return -EINVAL;

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
nsim_dev_health_break_write() in drivers/net/netdevsim/health.c accept a
message that is too long for a devlink formatted message?

The check above allows up to PAGE_SIZE bytes, while a single value is limited
to DEVLINK_FMSG_MAX_SIZE, which is smaller than PAGE_SIZE:

net/devlink/health.c:devlink_fmsg_put_value() {
    ...
	if (value_len > DEVLINK_FMSG_MAX_SIZE) {
		fmsg->err = -EMSGSIZE;
		return;
	}
    ...
}

When the message length plus its terminating NUL exceeds that limit,
nsim_dev_dummy_reporter_dump() leaves fmsg->err set to -EMSGSIZE and
devlink_health_do_dump() discards the automatic dump.

__devlink_health_report() ignores the return value of
devlink_health_do_dump(), so the write can still report success.

If recovery succeeds, the oversized string is saved in recovered_break_msg.
Would nsim_dev_dummy_reporter_diagnose() then hit the same limit on every
diagnose request until a shorter message replaces it?

>  	break_msg = memdup_user_nul(data, count);
> @@ -158,10 +163,14 @@ static ssize_t nsim_dev_health_break_write(struct file *file,
>  	if (break_msg[count - 1] == '\n')
>  		break_msg[count - 1] = '\0';
>  
> -	ctx.break_msg = break_msg;
> -	err = devlink_health_report(health->dummy_reporter, break_msg, &ctx);
> -	if (err)
> +	if (!devl_trylock(devlink)) {
> +		err = -EBUSY;
>  		goto out;
> +	}

[Severity: Medium]
Can this devl_trylock() in nsim_dev_health_break_write()
(drivers/net/netdevsim/health.c) drop health events during ordinary lock
contention, and not only when the reporter is being torn down?

The trylock can't tell nsim_dev_health_exit() waiting in
debugfs_remove_recursive() from a short, unrelated holder of devlink->lock.
Any devlink netlink request on the instance is one such holder. Another is
netdevsim's own trap worker, which takes the lock about every 100 ms for as
long as the device exists:

drivers/net/netdevsim/dev.c:nsim_dev_trap_report_work() {
    ...
	if (!devl_trylock(priv_to_devlink(nsim_dev))) {
		queue_delayed_work(system_dfl_wq,
				   &nsim_dev->trap_data->trap_report_dw, 1);
		return;
	}
    ...
}

That worker requeues itself when its trylock fails, but here the report is
skipped. error_count, health_state, the dump and the recovery are all left
untouched. Before this patch, the same contention only delayed the write.

Could this make dummy_reporter_test() in
tools/testing/selftests/drivers/net/netdevsim/devlink.sh flaky? It writes
break_health once per step without retrying, then checks exact counters:

	echo "$BREAK_MSG"> $DEBUGFS_DIR/health/break_health
	check_err $? "Failed to break dummy reporter"

	check_reporter_info dummy error 1 0 0 false

The commit message says "writers back off with -EBUSY instead of blocking when
devlink->lock is held", but doesn't mention that ordinary contention now loses
the event.

Would returning restart_syscall() on trylock failure work here, as other net/
code does? That drops the debugfs reference so removal can proceed. The
restarted write then either gets the lock or fails with -EIO from
debugfs_file_get() once the file is unlinked.

> +
> +	ctx.break_msg = break_msg;
> +	err = devl_health_report(health->dummy_reporter, break_msg, &ctx);
> +	devl_unlock(devlink);

[ ... ]

> diff --git a/net/devlink/health.c b/net/devlink/health.c
> index 8ce6cd399cb7d..cf0fa5ef092a5 100644
> --- a/net/devlink/health.c
> +++ b/net/devlink/health.c
> @@ -652,8 +652,9 @@ devlink_health_recover_abort(struct devlink_health_reporter *reporter,
>  	return false;
>  }
>  
> -int devlink_health_report(struct devlink_health_reporter *reporter,
> -			  const char *msg, void *priv_ctx)
> +static int __devlink_health_report(struct devlink_health_reporter *reporter,
> +				   const char *msg, void *priv_ctx,
> +				   bool lock)
>  {
>  	enum devlink_health_reporter_state prev_health_state;
>  	struct devlink *devlink = reporter->devlink;

[Severity: Medium]
This isn't a bug introduced by this patch, but is the reporter state in
__devlink_health_report() (net/devlink/health.c) safe to access before
devlink->lock is taken when lock is true?

On the devlink_health_report() path, these updates run unlocked:

	reporter->error_count++;
	prev_health_state = reporter->health_state;
	reporter->health_state = DEVLINK_HEALTH_REPORTER_STATE_ERROR;

The devlink_health_recover_abort() call and the auto_dump and auto_recover
checks are also made without the lock. devlink_health_reporter_recover()
writes health_state, and devlink_nl_health_reporter_set_doit() writes the
recovery and dump settings, both with the lock held.

Could a new error that arrives while another recovery is finishing go
unrecovered?

CPU0 (holds devlink->lock)
devlink_health_reporter_recover()
    reporter->ops->recover() succeeds

CPU1
devlink_health_report()
    __devlink_health_report()
        prev_health_state = DEVLINK_HEALTH_REPORTER_STATE_ERROR
        health_state = DEVLINK_HEALTH_REPORTER_STATE_ERROR

CPU0
    health_state = DEVLINK_HEALTH_REPORTER_STATE_HEALTHY

CPU1
        devlink_health_recover_abort() returns true
        return -ECANCELED

The reporter then shows healthy although the second error was never
recovered. Concurrent reports could also lose error_count increments.

The refactor keeps this window for existing devlink_health_report() callers,
while the new devl_health_report() path runs fully locked.

> @@ -677,21 +678,40 @@ int devlink_health_report(struct devlink_health_reporter *reporter,
>  	}
>  
>  	if (reporter->auto_dump) {
> -		devl_lock(devlink);
> +		if (lock)
> +			devl_lock(devlink);
>  		/* store current dump of current error, for later analysis */
>  		devlink_health_do_dump(reporter, priv_ctx, NULL);

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but does
the automatic dump taken here keep dummy_reporter_test() in
tools/testing/selftests/drivers/net/netdevsim/devlink.sh from testing an
8192-byte dump?

The test clears the first dump, then writes break_health again with auto_dump
still enabled. That caches a new dump built with binary_len set to 16. Later
it does:

	echo 8192 > $DEBUGFS_DIR/health/binary_len
	check_err $? "Failed set dummy reporter binary len to 8192"

	local dump=$(devlink health dump show $DL_HANDLE reporter dummy -j)
	check_err $? "Failed show dump of dummy reporter"

The cached dump isn't cleared before the show command, so
devlink_health_do_dump() returns early and the old small dump is returned:

net/devlink/health.c:devlink_health_do_dump() {
    ...
	if (reporter->dump_fmsg)
		return 0;
    ...
}

Also, $? after "local dump=$(...)" is the status of local rather than of
devlink, so check_err can't detect a failed command. The size of the returned
binary is never checked either.

Should the test clear the dump after setting binary_len, declare dump
separately from the assignment, and verify the returned size?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227175736.14720-1-industriessnic%40gmail.com
