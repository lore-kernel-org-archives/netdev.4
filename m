Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955227;
	b=rfkzxMr0dVuYuWBvw1nQ0H2g7dzf04F/dxBhuG6UXE50SKrtdmzkEUffPOYp0f+TBnEL
	 pvkQAMSv13tlMW+locCAPN9dZ96qz8k0v8WkC+4VjGlTNJIyNgQE9pKtvKjuu83GkpAg7
	 LqJ3xOD2z5ljts/O7Hqa4qVrTZzAeV9u872MqlE3G7rNkrEq0ulqn8TmhOLVOqDZlDGsy
	 bwOmoXJFoFkCvHR3okmEcUZO0wAHBqQQ6cYkPYO84SCx2ZHYwxIlZVIrvDcYHXyG1hDoN
	 WYqNrW5cZaktxLOSG1vAj7nh2xTPpKERW8Qc/u5FLfzj7njiC5Y8SkXRhI+cGEwOVRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955227;
	h=DMARC-Filter:DKIM-Signature:To:Content-Type:User-Agent:Received:From:
	 Content-Transfer-Encoding:Subject:Date:Mime-Version:X-Lms-Return-Path:
	 References:Cc:Message-Id:X-Original-From:In-Reply-To;
	bh=otUs2n6PHsl+T81fTJmlfXdvPeFZ30DV2Ys+V0TF34k=;
	b=0mI1mYjk5nTMUjoabPkuDlW18+XszS2OirAMUeoJqOkOhHYZwtkDhpfPNjgTTaijWWyA
	 MHvWN6ur4+QW8oEyJPw31GGjgJTBguXvhz/43Xc+smJqgKrsUTSdyXJN3sYB+v1BEA0ND
	 lsouaPWTojrnLAxWwbhXzbWhZZvq2TduHGwX8SRzV1V3GAMH6nRrSryClHXClnzKmET0n
	 uD9Yf0pgPqmCzzYTCyzRqlKsIw8AkYLVvfysV6GtlUvd1kCIhGaYPaiyaFBvEizbv54Q6
	 GS22u+dWBQ3TeykcenoSZYmQu0gH9E6LeX7r2gDicYEXYiMgVYtSkPBjPxYapKWyAnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=WM5g52Pk;
	arc=none smtp.remote-ip=209.127.231.40
Received: from va-2-40.ptr.blmpb.com (va-2-40.ptr.blmpb.com [209.127.231.40])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1463C606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 16:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1463C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=WM5g52Pk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1797955214; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=otUs2n6PHsl+T81fTJmlfXdvPeFZ30DV2Ys+V0TF34k=;
 b=WM5g52PkUGpmJXJZLu5yUMlJ4XW+NFupeciyt00EAsBaKbXibRD51QuiV76sNbIG/DMHyF
 u9awSLfIBkZ1RvJJJ2DECzmp5ZVzNbn03213VroNnkwZ5IXjq0MqT/cspNG5SVI4Wl3JbI
 wWM5IsYlcvWARtQaMgR0In7reSkioCDyMlO+UtkOoSBx1vv1xfIbf75rSMpl0NlP6Gh6I2
 sVNYZPh5cOscAkDEk5693TEyMG+ENgFrACpbYJ665ymcuEwHJaE5obL7hoqAsXRMFDpsFT
 pMzIatOQyNXWi+MVGatNhhN986kDdcxKB22aQkqTZT2fMiejHZ7Nmn6IDrrlhQ==
To: <netdev-bot+sashiko@kernel.org>
Content-Type: text/plain; charset=UTF-8
User-Agent: Mozilla Thunderbird
Received: from [127.0.0.1] ([183.193.56.44]) by smtp.feishu.cn with ESMTPS; Wed, 23 Dec 2026 00:00:07 +0800
From: "Xin Tian" <tianx@yunsilicon.com>
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v3 03/11] net/xsc: add the command queue
Date: Wed, 23 Dec 2026 00:00:01 +0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b2a9e87+12da9d+vger.kernel.org+tianx@yunsilicon.com>
References: <20261208120501.692010-4-tianx@yunsilicon.com> <179708466494.3148.8658520762366772932@kernel.org>
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@google.com>, 
	<kuba@kernel.org>, <pabeni@redhat.com>, <leon@kernel.org>, 
	<huangjunxian6@hisilicon.com>, <weihg@yunsilicon.com>, 
	<netdev@vger.kernel.org>, <kerneljasonxing@gmail.com>
Message-Id: <d8fcad3b-b19c-4c21-aade-4f83c3ba55e6@yunsilicon.com>
X-Original-From: Xin Tian <tianx@yunsilicon.com>
In-Reply-To: <179708466494.3148.8658520762366772932@kernel.org>

On 12/12/2026 10:11 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 9 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 7 =C2=B7 Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] Command completions are collected by an always-on polling
>    kthread, and the commit message does not say so.
> - [Medium] One command timeout disables the command queue until the
>    driver is unbound.
> - [Medium] Teardown leaves the device with stale DMA targets and an
>    unquiesced command queue.
> - [Medium] A timed-out command's entry and its DMA mailboxes leak if its
>    slot is reused after a late completion.
> - [Medium] The response-ring phase (owner) bit is learned from an entry
>    that may not have been written yet.
> - [Medium] xsc_cmd_comp_handler() trusts the device-supplied rsp->idx and
>    reads cmd->cmd_entry_mask and cmd->ent_arr[idx] without alloc_lock=E2=
=80=A6
> - [Medium] net/xsc: missing PCIe disconnect check and log flood in
>    xsc_cmd_cq_polling()
> - [Low] The comment and the code disagree on whether entry allocation can
>    fail.
> - [Low] The sticky 'queue is dead' gate, cmd->cmd_status, is read and
>    written without any lock or READ_ONCE/WRITE_ONCE.
>
> --
>
> net/xsc: add the command queue
>
> This adds the firmware command queue for the xsc driver. It sets up
> request and response rings with dma_pool mailboxes and a kthread that
> polls for completions. It also adds a synchronous xsc_cmd_exec() that
> maps firmware status to an errno, and probe now checks the cmdq version.
>
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/cmd.c b/drivers/net=
/ethernet/yunsilicon/xsc/pci/cmd.c
>> new file mode 100644
>> index 0000000000000..39516d126e976
>> --- /dev/null
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/cmd.c
>> @@ -0,0 +1,723 @@
> [ ... ]
>
>> +static int xsc_cmd_invoke(struct xsc_core_device *xdev, struct xsc_cmd_=
msg *in,
>> +			  struct xsc_cmd_msg *out, u8 *status)
>> +{
> [ ... ]
>
>> +	init_completion(&ent->done);
>> +	down(&cmd->sem);
>> +	ent->idx =3D xsc_alloc_ent(cmd);
>> +	if (ent->idx < 0) {
>> +		pci_err(xdev->pdev, "failed to allocate command entry\n");
>> +		up(&cmd->sem);
>> +		kfree(ent);
>> +		return -ENOMEM;
>> +	}
> [Severity: Low]
> This isn't a bug, but the comment in struct xsc_cmd in cmd.h says:
>
>      /* the bitmap holds per-entry slots, the semaphore caps outstanding
>       * commands at max_reg_cmds so xsc_alloc_ent() cannot fail
>       */
>
> If that is true, this branch is dead code. If it isn't, the comment is
> wrong. Either way, this branch turns the -ENOSPC from xsc_alloc_ent()
> into -ENOMEM. Should one of them be adjusted?
Thanks for pointing out. Will del the branch.
>
>> +	spin_lock_irqsave(&cmd->alloc_lock, flags);
>> +	cmd->ent_arr[ent->idx] =3D ent;
>> +	spin_unlock_irqrestore(&cmd->alloc_lock, flags);
> [ ... ]
>
>> +	timeout =3D msecs_to_jiffies(XSC_CMD_TIMEOUT_MSEC);
>> +	if (!wait_for_completion_timeout(&ent->done, timeout)) {
>> +		cmd->cmd_status =3D XSC_CMD_STATUS_TIMEDOUT;
> [Severity: Medium]
> Does one 10 second timeout disable the command queue until the driver is
> unbound?
>
> Once cmd_status is set to XSC_CMD_STATUS_TIMEDOUT here, _xsc_cmd_exec()
> rejects every later command as soon as it is called:
>
>      if (cmd->cmd_status =3D=3D XSC_CMD_STATUS_TIMEDOUT)
>          return -ETIMEDOUT;
>
> The only other write to cmd_status is the XSC_CMD_STATUS_NORMAL setting
> in xsc_cmd_init(). If the late response does arrive,
> xsc_cmd_comp_handler() frees the slot and calls up(&cmd->sem). It never
> restores cmd_status, so the queue cannot recover from a short firmware
> stall.
>
> Later in the series every CQ/QP/EQ create and destroy goes through
> xsc_cmd_exec(). So do the MTU, MAC and vport queries and the event
> query. After one timeout, every destroy command fails immediately and
> the objects stay allocated in the firmware.
>
> The commit message describes a plain synchronous submit. Could this
> policy be described in the commit message? Or could the queue recover
> when the late completion arrives?

 =C2=A0 Yes, this is intentional. Once a command times out, we treat the
 =C2=A0 command queue as unusable and fail all subsequent commands rather t=
han
 =C2=A0 trying to recover from a late completion. We will describe this pol=
icy
 =C2=A0 in the commit message.

>> +		pci_err(xdev->pdev, "wait for opcode 0x%x response timeout\n",
>> +			xsc_msg_to_opcode(in));
>> +		/* the entry stays registered for the completion handler */
>> +		return -ETIMEDOUT;
>> +	}
>> +
>> +	err =3D ent->ret;
>> +	*status =3D ent->status;
>> +
>> +	spin_lock_irqsave(&cmd->alloc_lock, flags);
>> +	if (cmd->ent_arr[ent->idx] =3D=3D ent)
>> +		cmd->ent_arr[ent->idx] =3D NULL;
>> +	spin_unlock_irqrestore(&cmd->alloc_lock, flags);
>> +	kfree(ent);
>> +
>> +	return err;
>> +}
>> +
>> +static void xsc_cmd_comp_handler(struct xsc_core_device *xdev, u8 idx,
>> +				 struct xsc_rsp_layout *rsp)
>> +{
>> +	struct xsc_cmd *cmd =3D xdev->cmd;
>> +	struct xsc_cmd_work_ent *ent;
>> +
>> +	if (idx >=3D cmd->max_reg_cmds || (cmd->cmd_entry_mask & BIT(idx))) {
>> +		pci_err(xdev->pdev, "idx[%d] exceeds max cmds or has no request\n",
>> +			idx);
>> +		return;
>> +	}
>> +	ent =3D cmd->ent_arr[idx];
>> +	if (!ent) {
>> +		pci_err(xdev->pdev, "idx[%d] has no command entry\n", idx);
>> +		return;
>> +	}
>> +
>> +	memcpy(ent->out->first, rsp->out, sizeof(rsp->out));
> [Severity: Medium]
> Can a duplicate or spurious completion cause a use-after-free here?
>
> The idx comes from the device. It is checked against cmd_entry_mask and
> used to look up ent_arr[idx] without holding alloc_lock.
>
> In xsc_cmd_invoke(), the bitmap clear in xsc_alloc_ent() and the
> ent_arr[idx] =3D ent store happen under two separate lock sections. Later
> the waiter clears ent_arr[idx] and kfree()s the entry, and then
> _xsc_cmd_exec() frees the mailboxes.
>
> Suppose the device sends a second response for an idx that was just
> completed and has already been given to a new command Y, so its bit is
> clear. The poller passes the bitmap check and can load the previous
> entry X while X's waiter is freeing it:
>
> poller thread                        X's waiter in xsc_cmd_invoke()
> xsc_cmd_comp_handler()
>    ent =3D cmd->ent_arr[idx];  /* X */
>                                       cmd->ent_arr[ent->idx] =3D NULL;
>                                       kfree(ent);
>    memcpy(ent->out->first, ...);
>    xsc_free_ent(cmd, ent->idx);
>    complete(&ent->done);
>    up(&cmd->sem);
>
> This writes device data into freed memory. It sets a bit using an index
> read from freed memory and completes a freed completion. It also adds an
> extra count to the semaphore. If ent_arr[idx] already points to Y, Y is
> completed with X's duplicate data instead.
>
> Nothing links a reply to a specific submission, such as a sequence or
> generation tag. One possible non-malicious source of duplicate replies
> is the retry in xsc_cmd_err_handler(). It rewrites REQ_PID on HW
> read/write request errors:
>
>      spin_lock_irqsave(&cmd->doorbell_lock, flags);
>      xsc_update_cmdq_req_pid(xdev, cmd->cmd_pid);
>      cmd->retry_cnt++;
>
> Another is stale request entries left over from a previous binding.
>
> If the device sends exactly one response per request, this path is
> safe. Does the hardware guarantee that, including after the retry?
 =C2=A0 This is guaranteed by the hardware: each request receives exactly o=
ne
 =C2=A0 response, and there is no retry path. Duplicate or spurious complet=
ions
 =C2=A0 cannot occur, so no additional defense is needed here.
>> +	ent->ret =3D 0;
>> +	ent->status =3D ((struct xsc_outbox_hdr *)ent->out->first)->status;
>> +	cmd->retry_cnt =3D 0;
>> +
>> +	xsc_free_ent(cmd, ent->idx);
>> +	complete(&ent->done);
>> +	up(&cmd->sem);
>> +}
> [Severity: Medium]
> Does this leak the timed-out work entry and both of its mailbox chains
> when the late completion arrives?
>
> On timeout, xsc_cmd_invoke() leaves ent in cmd->ent_arr[ent->idx].
> _xsc_cmd_exec() then returns without freeing inb/outb, so ent->in and
> ent->out are the only references to them.
>
> When the late response arrives, this handler calls xsc_free_ent(), which
> puts the bit back in cmd_entry_mask, and then up(&cmd->sem). It neither
> clears ent_arr[idx] nor frees the entry.
>
> Another submitter may have passed the cmd_status check in
> _xsc_cmd_exec() before the TIMEDOUT store. It can then get the same slot
> from find_first_bit(), and xsc_cmd_invoke() overwrites the only pointer
> to the old entry:
>
>      cmd->ent_arr[ent->idx] =3D ent;
>
> When the new command finishes, ent_arr[idx] is set to NULL, so the loop
> in xsc_cmd_cleanup() never sees the old entry. Later in the series there
> are concurrent submitters, xsc_event_work() and the netdev/ethtool ops.
>
> The leaked mailboxes are still allocated from cmd->pool, so
> dma_pool_destroy() reports the pool as busy and skips freeing all of its
> pages.
>
> Should the late-completion path free the timed-out entry and its
> messages?
 =C2=A0 A late completion is not an expected condition; it indicates a seri=
ous
 =C2=A0 failure. The driver does not try to recover from that case, so ther=
e is
 =C2=A0 no need to free the timed-out entry and its mailboxes in the
 =C2=A0 late-completion path.
>
> [ ... ]
>
>> +static int xsc_cmd_cq_polling(void *data)
>> +{
> [ ... ]
>
>> +	while (!kthread_should_stop()) {
>> +		cond_resched();
>> +
>> +		err_status =3D xsc_read_cmdq_err_status(xdev);
>> +		if (err_status)
>> +			xsc_cmd_err_handler(xdev, err_status);
>> +
>> +		cq_pid =3D xsc_get_cmdq_rsp_pid(xdev) & XSC_CMDQ_INDEX_MASK;
>> +		if (cmd->cq_cid =3D=3D cq_pid) {
>> +			usleep_range(1000, 2000);
>> +			continue;
>> +		}
> [Severity: Medium]
> What happens to the poller if the device goes away while the driver is
> bound, for example on surprise removal or a link drop?
>
> Every pass of this loop reads the error status and RSP_PID registers
> from BAR0. Neither value is checked for the all-ones pattern that a
> failed MMIO read returns.
>
> When err_status reads as 0xffffffff, xsc_cmd_err_handler() goes through
> every branch of its while (stat) loop. That prints five pci_err()
> lines, plus the pci_warn() once retry_cnt has reached
> XSC_CMD_MAX_RETRY_CNT. retry_cnt is only reset in
> xsc_cmd_comp_handler(), so after three passes all six messages come
> out on every pass. Writing the value back through
> xsc_clear_cmdq_err_status() cannot clear it on a dead link. The same
> thing happens with any error bit the hardware fails to clear.
>
> The idle path sleeps only 1-2 ms, so this is several thousand
> unratelimited lines per second per function. That can stall a system
> logging to a serial console. Only the "buffer not ready" message in
> this loop uses dev_err_ratelimited().
>
> The RSP_PID read has a related problem. 0xffffffff masked with
> XSC_CMDQ_INDEX_MASK becomes 31, which looks like a valid producer
> index. If cq_cid is anywhere else, the poller treats the slots up to 31
> as newly written. Those slots hold either zeroes or stale entries from
> an earlier lap.
>
> When a slot's owner bit matches the learned one, it is passed to
> xsc_cmd_comp_handler(). That can complete an outstanding command with a
> stale or zeroed reply and status OK, instead of letting it time out.
> For slots with no matching request, it prints the unratelimited "has
> no request" error instead.
>
> Could the poller treat an all-ones read as a dead device and stop
> processing, using PCI_POSSIBLE_ERROR() or pci_dev_is_disconnected()?
> Could the messages in xsc_cmd_err_handler() also be ratelimited?
 =C2=A0 We will adopt the suggestion: the poller will detect an all-ones MM=
IO=20
read
 =C2=A0 (PCI_POSSIBLE_ERROR() / pci_dev_is_disconnected()) and stop=20
processing on a
 =C2=A0 dead device, and the messages in xsc_cmd_err_handler() will be=20
ratelimited.
> [Severity: Medium]
> Is an always-on polling kthread the intended way to collect command
> completions?
>
> xsc_cmd_init() always creates and wakes xsc_cmd_cq_polling, and the
> thread runs until xsc_cmd_cleanup(). When the queue is idle, each pass
> does at least two MMIO reads (error status and RSP_PID) and then sleeps
> for 1-2 ms.
>
> That is roughly 500-1000 wakeups per second for each bound function,
> even with no command outstanding. At this commit the only command sent
> is the version query at probe.
>
> The commit message only says "Provide a synchronous submit that waits
> for the reply". Could it mention and justify this periodic wakeup, for
> example if the hardware has no cmdq completion interrupt? At the end of
> the series the only interrupt registered is the async event vector
> (xsc_eth_event), not a cmdq completion interrupt.
>
> Also, every instance gets the same thread name, "xsc_cmd_cq_polling",
> so the threads for different devices can't be told apart in ps.
We will describe and justify the periodic polling in the commit message.
>> +
>> +		rsp =3D xsc_get_cq_inst(cmd, cmd->cq_cid);
>> +		if (!cmd->ownerbit_learned) {
>> +			cmd->ownerbit_learned =3D 1;
>> +			cmd->owner_bit =3D xsc_rsp_owner_bit(rsp);
>> +		}
>> +		if (cmd->owner_bit !=3D xsc_rsp_owner_bit(rsp)) {
> [Severity: Medium]
> Can the first response entry be consumed before the device has written
> it?
>
> The owner bit is learned from the same entry it is about to check, so
> the check below always passes for that entry. xsc_cmd_init() zero-fills
> cq_buf and sets ownerbit_learned =3D 0. cq_cid is read from the hardware,
> so it is unknown which wrap the ring is on.
>
> The "rsp doorbell advanced but buffer not ready" branch suggests that
> RSP_PID can advance before the entry's DMA write is visible. If the
> first poll lands in that window, the poller consumes a zeroed entry:
> rsp->idx is 0 and out[] is all zeros.
>
> xsc_cmd_comp_handler() then completes slot 0 with status OK and a zeroed
> reply. Slot 0 always belongs to the first command, the cmdq version
> check. The real response lands in a ring slot the poller has already
> passed.
>
> The learned owner bit is then 0. If the device is actually writing 1,
> every later entry mismatches and the poller keeps looping in the
> msleep(20) branch. Every command then times out.
>
> Separately, on any lap where the device writes owner=3D0, a zeroed ring
> can't tell a written entry from an unwritten one. A CQ or QP create
> could then complete with a zeroed reply (object number 0, status OK).
>
> Could the poller start from a known owner bit value instead of learning
> it from an entry that may not have been written yet?
 =C2=A0 We would prefer to keep this as is. The initial owner bit cannot be
 =C2=A0 determined up front and must be learned from the first response. Th=
e=20
first
 =C2=A0 response is for the short QUERY_CMDQ_VERSION command, so there is n=
o=20
window
 =C2=A0 where the doorbell advances before the data is written. For longer=
=20
responses
 =C2=A0 to later commands, the existing owner-bit check branch remains as t=
he
 =C2=A0 safeguard. We will add a comment in xsc_cmd_cq_polling() explaining=
=20
this.
>> +			dev_err_ratelimited(&xdev->pdev->dev,
>> +					    "rsp doorbell advanced but buffer not ready %u %u\n",
>> +					    cmd->cq_cid, cq_pid);
>> +			msleep(20);
>> +			continue;
>> +		}
> [ ... ]
>
>> +static int _xsc_cmd_exec(struct xsc_core_device *xdev,
>> +			 void *in, unsigned int in_size,
>> +			 void *out, unsigned int out_size)
>> +{
> [ ... ]
>
>> +	if (cmd->cmd_status =3D=3D XSC_CMD_STATUS_TIMEDOUT)
>> +		return -ETIMEDOUT;
> [Severity: Low]
> Can this check race with the store in xsc_cmd_invoke()?
>
> cmd_status is a plain u8. It is read here and written with a plain store
> after a timeout, with no lock and no READ_ONCE()/WRITE_ONCE().
>
> The flag is checked only once, before the mailboxes are allocated and
> before down(&cmd->sem) and the slot allocation. Nothing checks it again
> after down() or under alloc_lock.
>
> So a submitter that read XSC_CMD_STATUS_NORMAL just before another
> thread stored XSC_CMD_STATUS_TIMEDOUT still sends its command to
> firmware that has just stalled. This same window allows the ent_arr[idx]
> overwrite described above in xsc_cmd_comp_handler(). KCSAN would also
> report the data race on cmd_status.
cmd_status is now accessed with WRITE_ONCE() and READ_ONCE().
> [ ... ]
>
>> +void xsc_cmd_cleanup(struct xsc_core_device *xdev)
>> +{
> [ ... ]
>
>> +	pci_clear_master(xdev->pdev);
>> +
>> +	/* With DMA stopped, release entries still registered for late respons=
es
>> +	 * that will never come.
>> +	 */
>> +	for (i =3D 0; i < cmd->max_reg_cmds; i++) {
>> +		if (!cmd->ent_arr[i])
>> +			continue;
>> +		xsc_free_msg(xdev, cmd->ent_arr[i]->in);
>> +		xsc_free_msg(xdev, cmd->ent_arr[i]->out);
>> +		kfree(cmd->ent_arr[i]);
>> +		cmd->ent_arr[i] =3D NULL;
>> +	}
>> +
>> +	dma_free_coherent(&xdev->pdev->dev, PAGE_SIZE, cmd->cq_buf, cmd->cq_dm=
a);
>> +	dma_free_coherent(&xdev->pdev->dev, PAGE_SIZE, cmd->cmd_buf, cmd->dma)=
;
>> +	dma_pool_destroy(cmd->pool);
> [Severity: Medium]
> Does the device still hold DMA addresses for these rings and mailboxes
> after they are freed?
>
> Neither this function nor the err_free_cq path in xsc_cmd_init() resets
> the cmdq or clears the CMDQM_HOST_{REQ,RSP}_BUF_BASE_{H,L} registers
> before freeing cq_buf, cmd_buf and the mailboxes. The only protection is
> pci_clear_master().
>
> A timed-out command also stays outstanding in the device, still holding
> its in_ptr/out_ptr mailbox addresses. No abort or reset is sent.
>
> The comment says the late responses "will never come", but that is only
> true while Bus Master Enable stays off. The next probe can come from a
> rebind, a module reload, or a retry after a failed version check. On
> that probe the sequence is:
>
> xsc_pci_init()
>    pci_set_master(pdev);
>    ...
>    xsc_cmd_init()
>      xsc_set_cmdq_req_buf_addr(xdev, addr_h, addr_l);
>      xsc_set_cmdq_rsp_buf_addr(xdev, addr_h, addr_l);
>
> The pci_disable_device() call between the two probes does not reset the
> function. So in that window the device is a bus master whose ring and
> mailbox addresses point into freed memory. If the firmware then
> completes the pending command or fetches requests, it would DMA into, or
> read from, memory that has since been reallocated.
>
> There is also no REQ consumer-index register (xsc_reg.h only defines
> REQ_PID). So xsc_cmd_init() can't tell whether the device still has
> unconsumed request entries. The device could fetch them from the freshly
> zeroed cmd_buf (idx 0, in_ptr/out_ptr 0), and the bogus response would
> be matched to slot 0.
>
> Whether this happens depends on whether the device holds a DMA it could
> not issue while Bus Master Enable was off and issues it once the bit is
> set again, rather than dropping it. Could the teardown reset the cmdq or
> clear the ring base registers before freeing the rings?
 =C2=A0 We would prefer not to change this. On normal close the device is i=
dle:
 =C2=A0 commands are strictly synchronous request/reply, so there is no in-=
flight
 =C2=A0 DMA when teardown runs. The only case with outstanding DMA is a com=
mand
 =C2=A0 timeout, where the device is already broken and recovery requires a=
 power
 =C2=A0 cycle; in that state the command channel is left fail-stop and is n=
ot

 =C2=A0 touched again.


Thanks,

Xin
