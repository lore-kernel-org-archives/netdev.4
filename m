Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632261;
	b=cLdY6TSgpziFYY1ZwTCERZF6K8EZ3dzLEaEIx4EdIgmdiPLyLRWJ76Pjf548rdnnQ1It
	 clTDnA5Nu2OvjUyKeoEunQ+6M5se0kemTyutyDK1zdrHi384c2zM42FnJmUXgB3ieb1n0
	 XxIShz/cn7mEFbA+xEoTIsD+yh09Z2sRGrlmtgUNNsKH3UBEF0ndjBvfrpXYcCVwTcbgy
	 cbmSmp+vB93SihouAKaXe4/gASJIfuFW01HXkxUExhIGS5GB3GQDfztuvFLbX4Lt/hueE
	 xfSyuJfX6JuqXMqv57ZfVWF0GcOa7/gnrHthy7MRBvNgXy52OqlzQ7oF9/jI+JvlHow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632261;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hpYVc2TueOFVSA7B0TTog8mU2ZEezRgWMv1D3ZWXJ9g=;
	b=j+yIXY13giiZOKbZJX4GOIh9Kas6NuQukYTH7z9vbq143pEO3un50GQTR4Mj38qLuv/6
	 AkuE61G8P48lnDogXpysyanMzx+rQHaUs6wVL5coqE3JM/uTeLkQPwlSGaabt/e+5CfoL
	 jDfSUellmmR0OZxEf/NeerdAj9feCLpvAv7uzyvEAFuIyKoLnJ6iTOQd40GysL89+uIvh
	 pU4tKuEbQnsQ9m+PqA1dLa9qiLUCb4wKH6huxsJe3a8G95oWLFIGBH53xN1DD7NQ4yKks
	 Q5hqXLUn2mW9D4wcvYeCpE+g1w7KgelDaX3/MtQgIQUmKpMl/mMQIhInuumXxoV1NoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQSlojOQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA0D606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 12:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQSlojOQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED7351F000D9;
	Wed, 30 Dec 2026 12:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632261;
	bh=hpYVc2TueOFVSA7B0TTog8mU2ZEezRgWMv1D3ZWXJ9g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aQSlojOQCyCvgFyjkBvL+daqyqPMBygoUEVLBsoVC7tdW1y8BWAk17muLfjWuDXEx
	 5EOYu+arOygI3BBCSJuu6awTYrnLfdDYNBl5MIQuy1cmVFyK9LP770zTRSpQVPTenY
	 cx+PLEsLIbF+vGlBF2HHV/Ti7GDegV3t86zUGwk76KaEpCucZAK6JZ1V9j8EWovCmn
	 VdNfgCl2ZHskHm6lzTgDHrDremEHfxC//Y7DdQ5v4HlZFTvz2E59WgkiLvqnzrjBNE
	 fEvB+/nSL1HtintYp8u0FMHkkv9gHIp6dMRLUp3Md6TIZoeYEWP0FALUJSZUAxYcmH
	 gacT0iVCLp6og==
Subject:
 Re: [PATCH net] net: wwan: iosm: Fix busy loop in devlink read on a signal
From: netdev-bot+sashiko@kernel.org
To: sinha.aryan03@gmail.com
Cc: netdev@vger.kernel.org, loic.poulain@oss.qualcomm.com,
 ryazanov.s.a@gmail.com, johannes@sipsolutions.net, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Wed, 30 Dec 2026 12:04:20 +0000
Message-ID: <179863226052.2435140.6932881105704726475@kernel.org>
In-Reply-To: <20261226170510.3240-1-sinha.aryan03@gmail.com>
References: <20261226170510.3240-1-sinha.aryan03@gmail.com>
X-sashiko-severity: Critical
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 1 · High: 1 (3) · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] The new -ERESTARTSYS return from ipc_imem_sys_devlink_read()
  sends an interrupted coredump straight into a use-after-free in…
- [High] The new `time_left < 0` exit in ipc_imem_sys_devlink_read()
  abandons a read while the modem still owes a response on control…
- [Medium] ipc_imem_sys_devlink_read() now returns the raw -ERESTARTSYS,
  and the devlink flash_update and region snapshot callbacks pass it on…
- [Medium] The new `time_left < 0` exit in ipc_imem_sys_devlink_read()
  leaves devlink_sio.devlink_read_pend set to 1 although no read is…
- [Low] The commit message states the root cause backwards.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but a failure in
  ipc_flash_link_establish() during probe leads to a NULL pointer…
- [High] This problem wasn't introduced by this patch, but
  ipc_devlink_init() calls devlink_register() before the driver state…
- [High] This problem wasn't introduced by this patch, but
  ipc_coredump_collect() leaks uninitialised kernel memory to user space.

--

net: wwan: iosm: Fix busy loop in devlink read on a signal

This commit stores the return value of
wait_for_completion_interruptible_timeout() in ipc_imem_sys_devlink_read()
and leaves the wait loop when that value is negative. Previously only a zero
return (timeout) ended the loop, so a pending signal made it spin.

> the function ipc_imem_sys_devlink_read() waits in a loop until the modem
> sends data and only leaves it on a timeout. With a signal pending,
>  the wait returns -ERESTARTSYS only once, so the loop spins without ever sleeping / timing
> out. If the modem does not reply, the task connot be even killed.

[Severity: Low]
Is "returns -ERESTARTSYS only once" the wrong way around?

In kernel/sched/completion.c, do_wait_for_common() checks for a signal before
it sleeps, whenever the completion is not done:

	if (signal_pending_state(state, current)) {
		timeout = -ERESTARTSYS;
		break;
	}

Nothing in the ipc_imem_sys_devlink_read() loop clears the signal, so every
call returns -ERESTARTSYS immediately, and that is why the old loop never
slept or timed out. If the error were returned only once, the next iteration
would sleep and end after IPC_READ_TIMEOUT.

Could this be reworded to something like "returns -ERESTARTSYS immediately on
every call"?

> diff --git a/drivers/net/wwan/iosm/iosm_ipc_imem_ops.c b/drivers/net/wwan/iosm/iosm_ipc_imem_ops.c
> index 109cf89304888..019c2e037c43c 100644
> --- a/drivers/net/wwan/iosm/iosm_ipc_imem_ops.c
> +++ b/drivers/net/wwan/iosm/iosm_ipc_imem_ops.c
> @@ -630,18 +630,24 @@ int ipc_imem_sys_devlink_read(struct iosm_devlink *devlink, u8 *data,
>  			      u32 bytes_to_read, u32 *bytes_read)
>  {
>  	struct sk_buff *skb = NULL;
> +	long time_left;
>  	int rc = 0;
>  
>  	/* check skb is available in rx_list or wait for skb */
>  	devlink->devlink_sio.devlink_read_pend = 1;
>  	while (!skb && !(skb = skb_dequeue(&devlink->devlink_sio.rx_list))) {

[ ... ]

> +		if (time_left < 0) {

[Severity: Critical]
Can this new return lead to a use-after-free of the uplink skb in
ipc_imem_sys_devlink_write()?

When a signal interrupts the read in ipc_coredump_collect(),
ipc_devlink_coredump_snapshot() in iosm_ipc_devlink.c immediately sends
another command while the signal is still pending:

coredump_collect_err:
	ipc_coredump_get_list(ipc_devlink, rpsi_cmd_coredump_end);
	return rc;

That goes through:

ipc_coredump_get_list()
  ipc_devlink_send_cmd()
    ipc_imem_sys_devlink_write()

The write queues the skb on channel->ul_list and schedules the tasklet. Unless
ul_sem has already completed, the wait then fails at once:

	ret = wait_for_completion_interruptible(&channel->ul_sem);

	if (ret < 0) {
		...
		ipc_pcie_kfree_skb(ipc_devlink->pcie, skb);
		goto out;
	}

The skb is unmapped and freed without being unlinked from ul_list and without
its transfer descriptor being reclaimed.

If the tasklet has not run yet, ipc_protocol_ul_td_send() in
iosm_ipc_protocol_ops.c dequeues and dereferences the freed skb:

	skb = skb_dequeue(p_ul_list);
	...
	pipe->skbr_start[head] = skb;

	td->buffer.address = IPC_CB(skb)->mapping;

If the tasklet has already run, the modem owns a descriptor pointing at an
unmapped and freed buffer, and ipc_imem_ul_pipe_process() later reaches the
same skb through skbr_start[].

The free in the write path is older than this patch, but the direct path from
an interrupted coredump read into that write looks new, since the read did not
previously return because of a signal.

Should the write avoid freeing an skb that the list, ring or device still
references, and should the coredump_end handshake avoid an interruptible wait
while a signal is pending?

[Severity: High]
What happens to the response the modem still owes when the read is abandoned
here?

ipc_imem_sys_devlink_notify_rx() in iosm_ipc_imem_ops.c queues late responses
unconditionally:

	skb_queue_tail(&ipc_devlink->devlink_sio.rx_list, skb);
	complete(&ipc_devlink->devlink_sio.read_sem);

The only purge of rx_list is in ipc_devlink_deinit(), so the next flash or
coredump command would dequeue the stale frame as its own reply.

In iosm_ipc_flash.c, ipc_flash_receive_data() checks the frame sizes, and
ipc_flash_proc_check_ebl_rsp() only tests for the error code:

	if (*rsp_code == IOSM_EBL_RSP_BUFF) {

The response pack_id is never compared with the command that was sent. Can a
stale success then be accepted for a different erase, set-address or sec-end
command?

Similarly, can chunks left over from an interrupted ipc_coredump_collect() end
up in another region's snapshot?

The -ETIMEDOUT exit has the same weakness, but only after the modem has been
silent for IPC_READ_TIMEOUT. The new exit can fire while the modem is actively
responding.

Would it be possible to drain or resynchronise the channel on abort, or to
wait for the outstanding response with a bounded non-interruptible or killable
wait?

> +			rc = time_left;

[Severity: Medium]
Does this expose -ERESTARTSYS to user space?

The flash_update and region snapshot callbacks pass the value on unchanged,
and devlink does not translate it. netlink_ack() in net/netlink/af_netlink.c
then copies it into the reply:

	errmsg->error = err;

User space would see errno 512 and the request would not be restarted. The
comment in include/linux/errno.h says these codes "should never be seen by
user programs".

Converting to -EINTR does not look sufficient either, because
netlink_rcv_skb() skips the ACK in that case and the requester would get no
reply:

	if (err == -EINTR)
		goto skip;

Also, any signal now aborts a flash or coredump, not only a fatal one. The
commit message only mentions that the task cannot be killed, so is an
interruptible wait intended here rather than a killable one?

> +			goto devlink_read_fail;

[Severity: Medium]
Does this goto leave devlink_sio.devlink_read_pend set to 1 with no read
pending?

The flag is only cleared after the loop has obtained an skb, and the
devlink_read_fail label in ipc_imem_sys_devlink_read() does not reset it.

ipc_devlink_deinit() in iosm_ipc_devlink.c uses the flag to decide whether to
purge the list:

	if (!ipc_devlink->devlink_sio.devlink_read_pend)
		skb_queue_purge(&ipc_devlink->devlink_sio.rx_list);

If the interrupted read was the last one, are skbs that the modem delivers
afterwards leaked when devlink_free() releases the structure holding rx_list?

Clearing devlink_read_pend at the devlink_read_fail label would cover both
this exit and the existing -ETIMEDOUT exit.

> +		}
>  	}
>  	devlink->devlink_sio.devlink_read_pend = 0;
>  	if (bytes_to_read < skb->len) {

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can a
failure in ipc_flash_link_establish(), one of the callers of this read, cause
a NULL pointer dereference during probe?

If ipc_imem_sys_devlink_open() fails, devlink_sio.channel is NULL and
ipc_imem_init() in iosm_ipc_imem.c still runs:

devlink_channel_fail:
	ipc_devlink_deinit(ipc_imem->ipc_devlink);

ipc_devlink_deinit() calls ipc_imem_sys_devlink_close() unconditionally, which
starts with:

	struct iosm_imem *ipc_imem = ipc_devlink->pcie->imem;
	...
	channel = ipc_imem->ipc_devlink->devlink_sio.channel;

ipc_pcie_probe() in iosm_ipc_pcie.c assigns pcie->imem only after
ipc_imem_init() returns, so ipc_imem is NULL here and the second statement
would oops before the NULL channel is even used.

The read failure path in ipc_flash_link_establish() has a related problem. It
calls ipc_imem_sys_devlink_close() itself, and the deinit path would then
close the channel again and decrement nr_of_channels twice.

[Severity: High]
This isn't a bug introduced by this patch, but is devlink_register() called
too early in ipc_devlink_init() in iosm_ipc_devlink.c?

At that point several fields used by the devlink callbacks are not yet set:

  - ipc_imem->ipc_devlink is assigned after ipc_devlink_init() returns
  - devlink_sio.channel is assigned later, in ipc_flash_link_establish()
  - ipc_pcie->imem is assigned after ipc_imem_init() returns

If a flash or region snapshot request arrives before probe finishes, it can
reach ipc_imem_sys_devlink_write():

	struct iosm_imem *ipc_imem = ipc_devlink->pcie->imem;
	...
	channel = ipc_imem->ipc_devlink->devlink_sio.channel;

Would this dereference a NULL ipc_imem?

The chip info read in ipc_flash_link_establish() also runs without the devlink
instance lock, so could a concurrent request compete with it for rx_list?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but does
ipc_coredump_collect() in iosm_ipc_coredump.c, another caller of this read,
expose uninitialised kernel memory to user space?

The snapshot buffer is not zeroed, and only actual_size bytes are filled:

	data_ptr = vmalloc(region_size);
	...
	remaining = devlink->cd_file_info[entry].actual_size;

ipc_devlink_create_region() registers the region with default_size, so
DEVLINK_CMD_REGION_READ also returns the unwritten tail through
devlink_region_snapshot_fill() in net/devlink/region.c:

	memcpy(chunk, &snapshot->data[curr_offset], chunk_size);

This happens whenever the dump is smaller than the region, with no error or
race needed. If no coredump list has been fetched, actual_size is 0 and the
whole snapshot is uninitialised.

Could this use vzalloc(), or clear the tail after the copy loop?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226170510.3240-1-sinha.aryan03%40gmail.com
